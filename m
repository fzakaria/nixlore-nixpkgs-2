From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mattermost: add preferNixConfig option, plugin support, and tests
Date: Sat, 01 Jan 2022 13:43:46 +0000
Message-ID: <119200.c1003561204@nixpkgs.nixlore.dev>
In-Reply-To: <119200@nixpkgs.nixlore.dev>
References: <119200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119200#issuecomment-1003561204
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@numinit I would appreciate it if you could tag me when making the decision of switching from the Extended Support Release versions to the latest release. My experience with Mattermost has been there they do not always handle database migrations between versions well, so I had chosen to only support the ESR versions in hopes that they would be more likely not to break.

That said, I appreciate your work on Mattermost, and maybe it could be fine to give them another chance at upgrade compatibility.

I also noticed you added back in that version suffix of -nixpkgs to the server derivation. I had removed that because I think there was some warning in the server logs on startup relating to it. I think I remember that it was trying to see if the version of Mattermost is out of date and failing to detect what version it was.

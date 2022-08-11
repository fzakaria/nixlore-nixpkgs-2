From: "TheDukeofErl" <TheDukeofErl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noisetorch: 0.12.0 -> 0.12.2
Date: Thu, 11 Aug 2022 02:16:50 +0000
Message-ID: <179088.c1211486126@nixpkgs.nixlore.dev>
In-Reply-To: <179088@nixpkgs.nixlore.dev>
References: <179088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179088#issuecomment-1211486126
X-GitHub-Login: TheDukeofErl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a somewhat related note, does Nix normally always use a versioned release? I ask because I don't think 0.12.3 (or whatever version will have the fix in) will be made for a little while longer: I've found some other issues with the update mechanism that will need to be fixed before that's done, amongst other things.

If Nix can use the git version (kind of like how the AUR handles things, with a "release" and "git" version), rather than the 0.12.2 version, that would let you guys have a good build sooner.

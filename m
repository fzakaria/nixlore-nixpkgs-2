From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: build from source
Date: Tue, 28 Mar 2023 18:02:11 +0000
Message-ID: <218923.r1361642203@nixpkgs.nixlore.dev>
In-Reply-To: <218923@nixpkgs.nixlore.dev>
References: <218923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218923#pullrequestreview-1361642203
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall I think adding an `npmWorkspace` arg can be workable for now to deal with workspaces. Please add it to the documentation too, if you can

I've also noticed npm sometimes tries to reach out to the registry even when the entire lockfile is cached when workspaces are involved, so if doing it like this avoids that, then great! I was dreading eventually having to look into that

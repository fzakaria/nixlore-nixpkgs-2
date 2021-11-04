From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nix: 2.3.16 -> 2.4
Date: Thu, 04 Nov 2021 15:31:31 +0000
Message-ID: <144197.c961158218@nixpkgs.nixlore.dev>
In-Reply-To: <144197@nixpkgs.nixlore.dev>
References: <144197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144197#issuecomment-961158218
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada Right, then I've solved the next issue you would encounter after this :)

Why does Nixpkgs even use nix-gitignore? Maybe it should be replaced by a solution without IFD like https://github.com/hercules-ci/gitignore.nix or just not use it at all.

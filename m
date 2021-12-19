From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: bash -> bashNonInteractive & bashInteractive -> bash
Date: Sun, 19 Dec 2021 17:54:44 +0000
Message-ID: <151227.rc771981441@nixpkgs.nixlore.dev>
In-Reply-To: <151227.rc771960784@nixpkgs.nixlore.dev>
References: <151227@nixpkgs.nixlore.dev> <151227.rc771960784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151227#discussion_r771981441
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
> @@ -198,6 +198,7 @@ in {
>      inherit passthruFun;
>      pythonAttr = "python3Minimal";
>      # strip down that python version as much as possible
> +    bash = bashUninteractive;

i already upvoted @dnadlinger's comment which meant i was going to do it.

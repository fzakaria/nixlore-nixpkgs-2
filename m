From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rimgo: init at 1.2.0 & module
Date: Wed, 13 Sep 2023 12:03:26 +0000
Message-ID: <253548.rc1324407945@nixpkgs.nixlore.dev>
In-Reply-To: <253548.rc1323866548@nixpkgs.nixlore.dev>
References: <253548@nixpkgs.nixlore.dev> <253548.rc1323866548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253548#discussion_r1324407945
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rimgo/package.nix b/pkgs/by-name/ri/rimgo/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +}:
> +buildGoModule rec {
> +  pname = "rimgo";
> +  version = "1.2.0";
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = pname;
> +    repo = pname;

Alright you win.
Some packages do seem to reuse the pname attribute if possible, but out of 12 relatively randomly picked packages that could have reused the pname attribute, only [one](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/development/tools/misc/whatstyle/default.nix) did.
Statistically, the standard deviation for my experiment would be way too high to come to any conclusion, but whatever.

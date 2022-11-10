From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] crystal: 1.2 -> 1.7
Date: Thu, 10 Nov 2022 07:33:55 +0000
Message-ID: <195606.rc1018739153@nixpkgs.nixlore.dev>
In-Reply-To: <195606.patch.52c3f58bad18@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev> <195606.patch.52c3f58bad18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606#discussion_r1018739153
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -255,23 +267,49 @@ rec {
> [...]
> +  crystal_1_5 = generic {
> +    version = "1.5.0";
> +    sha256 = "sha256-twDWnJBLc5tvkg3HvbxXJsCPTMJr9vGvvHvfukMXGyA=";
> +    binary = binaryCrystal_1_5;
> +  };
> +
> +  crystal_1_6 = generic {
> +    version = "1.6.1";

1.6.2 has been released

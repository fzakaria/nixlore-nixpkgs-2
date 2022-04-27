From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gucci: 0.1.0 -> 1.5.4
Date: Wed, 27 Apr 2022 02:29:14 +0000
Message-ID: <167544.rc859321309@nixpkgs.nixlore.dev>
In-Reply-To: <167544.patch.209c579d7fc5@nixpkgs.nixlore.dev>
References: <167544@nixpkgs.nixlore.dev> <167544.patch.209c579d7fc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167544#discussion_r859321309
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gucci/default.nix b/pkgs/tools/text/gucci/default.nix
> @@ -1,29 +1,31 @@
> [...]
> +  version = "1.5.4";
>  
>    src = fetchFromGitHub {
>      owner = "noqcks";
>      repo = "gucci";
> -    rev = version;
> -    sha256 = "0ksrmzb3iggc7gm51fl0jbb15d0gmpclslpkq2sl2xjzk29pkllq";
> +    rev = "1c7800b2079702ff99dcc0d9bc2934d797c94812";

If upstream tags version, it will be nice not to hardcode rev so we can get auto updates from r-ryantm.

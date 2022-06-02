From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lexicon: 3.9.4 -> 3.11.2
Date: Thu, 02 Jun 2022 13:41:25 +0000
Message-ID: <175939.rc887966464@nixpkgs.nixlore.dev>
In-Reply-To: <175939.patch.9a29237a78d0@nixpkgs.nixlore.dev>
References: <175939@nixpkgs.nixlore.dev> <175939.patch.9a29237a78d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175939#discussion_r887966464
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lexicon/default.nix b/pkgs/tools/admin/lexicon/default.nix
> @@ -1,60 +1,24 @@
> [...]
> +
> +  projectDir = fetchFromGitHub {
>      owner = "AnalogJ";
> -    repo = pname;
> -    rev = "v${version}";
> -    hash = "sha256-TySgIxBEl2RolndAkEN4vCIDKaI48vrh2ocd+CTn7Ow=";
> +    repo = "lexicon";
> +    rev = "v3.11.2";

this version information is also available in the toml file. does it make sense to get it from there? this way it also becomes impossible to accidentally check out a rev that does not match the toml file's description.

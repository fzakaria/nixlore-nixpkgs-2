From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lexicon: 3.9.4 -> 3.11.2
Date: Thu, 02 Jun 2022 13:54:52 +0000
Message-ID: <175939.rc887980638@nixpkgs.nixlore.dev>
In-Reply-To: <175939.rc887966464@nixpkgs.nixlore.dev>
References: <175939@nixpkgs.nixlore.dev> <175939.rc887966464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175939#discussion_r887980638
X-GitHub-Login: blitz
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

Fixed. It's not necessarily beautiful, though. :)

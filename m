From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Hunspell support for Central Thai (th-TH)
Date: Tue, 21 Dec 2021 04:04:29 +0000
Message-ID: <148582.rc772813145@nixpkgs.nixlore.dev>
In-Reply-To: <148582.rc772499762@nixpkgs.nixlore.dev>
References: <148582@nixpkgs.nixlore.dev> <148582.rc772499762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148582#discussion_r772813145
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
> @@ -821,4 +823,27 @@ in rec {
> [...]
>      license = with lib.licenses; [ agpl3Plus ];
>    };
> +
> +  /* THAI */
> +
> +  th_TH = th-th;
> +  th-th = mkDict {
> +    pname = "hunspell-dict-th-th";

I think `mkDict` doesn't take the `shortName`, no?

From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Hunspell support for Central Thai (th-TH)
Date: Tue, 21 Dec 2021 04:06:25 +0000
Message-ID: <148582.rc772813663@nixpkgs.nixlore.dev>
In-Reply-To: <148582.rc772497900@nixpkgs.nixlore.dev>
References: <148582@nixpkgs.nixlore.dev> <148582.rc772497900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148582#discussion_r772813663
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
> @@ -821,4 +823,27 @@ in rec {
> [...]
>    };
> +
> +  /* THAI */
> +
> +  th_TH = th-th;
> +  th-th = mkDict {
> +    pname = "hunspell-dict-th-th";
> +    version = "experimental-2021-11-17";

Normally on these types of versions, nixpkgs uses `unstable-${DATE}` but since the project branch is `experimental`, it seemed more appropriate; there is no `0.0.1` tag.

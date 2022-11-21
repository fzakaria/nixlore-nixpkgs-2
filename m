From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitLab: support for private repositories
Date: Mon, 21 Nov 2022 20:28:46 +0000
Message-ID: <176950.rc1028488319@nixpkgs.nixlore.dev>
In-Reply-To: <176950.rc892817884@nixpkgs.nixlore.dev>
References: <176950@nixpkgs.nixlore.dev> <176950.rc892817884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176950#discussion_r1028488319
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
> @@ -22,7 +22,7 @@
>  , ... } @ args:
>  
>  
> -lib.warnIf (extraPostFetch != "") "use 'postFetch' instead of 'extraPostFetch' with 'fetchzip' and 'fetchFromGitHub'."
> +lib.warnIf (extraPostFetch != "") "use 'postFetch' instead of 'extraPostFetch' with 'fetchzip' and 'fetchFromGitHub' or 'fetchFromGitLab'."

Squashed into the first commit, together with aligning args to fetchFromGitHub.

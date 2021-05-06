From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-utilities: version test
Date: Thu, 06 May 2021 10:15:06 +0000
Message-ID: <121896.rc627290358@nixpkgs.nixlore.dev>
In-Reply-To: <121896.rc627269923@nixpkgs.nixlore.dev>
References: <121896@nixpkgs.nixlore.dev> <121896.rc627269923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121896#discussion_r627290358
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -241,6 +246,7 @@ let
>      platformCompat
>      stdenvAdapters
>      trivialBuilders
> +    testUtilities

That's definitely possible, but `trivialBuilders` already exports about 15 different utilities. Putting test utilities in their own file seemed more readable to me.

Perhaps that was premature, and we should revisit thinking about splitting that file when we have some more test utilities (or find another axis to split `trivialBuilders` on). I'll put it in `trivialBuilders` for now.

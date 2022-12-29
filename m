From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psol: combine into one file
Date: Thu, 29 Dec 2022 04:35:10 +0000
Message-ID: <208164.rc1058723182@nixpkgs.nixlore.dev>
In-Reply-To: <208164.patch.2087e7e67b05@nixpkgs.nixlore.dev>
References: <208164@nixpkgs.nixlore.dev> <208164.patch.2087e7e67b05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208164#discussion_r1058723182
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/psol/default.nix b/pkgs/development/libraries/psol/default.nix
> @@ -1,5 +1,19 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "PageSpeed Optimization Libraries";
> +    homepage = "https://developers.google.com/speed/pagespeed/psol";
> +    license = licenses.asl20;
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    # WARNING: This only works with Linux because the pre-built PSOL binary is only supplied for Linux.
> +    # TODO: Build PSOL from source to support more platforms.

Oh, the classic ["temporary my ass"](https://stackoverflow.com/a/778275)

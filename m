From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apfsprogs: init at 2021.05.07
Date: Thu, 10 Jun 2021 12:08:23 +0000
Message-ID: <126394.rc649120362@nixpkgs.nixlore.dev>
In-Reply-To: <126394.rc649114791@nixpkgs.nixlore.dev>
References: <126394@nixpkgs.nixlore.dev> <126394.rc649114791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126394#discussion_r649120362
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/apfsprogs/default.nix b/pkgs/tools/filesystems/apfsprogs/default.nix
> @@ -0,0 +1,38 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "apfsprogs-unstable";
> +  version = "2021.05.07";

I also read this and interpreted "Also append "unstable" to the name" as appending to `pname`. But if you say that prepending "unstable" to the version instead is correct, then I'll do that.

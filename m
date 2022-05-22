From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchzip: extraPostFetch -> postFetch && tests
Date: Sun, 22 May 2022 13:58:51 +0000
Message-ID: <173430.rc878866308@nixpkgs.nixlore.dev>
In-Reply-To: <173430.patch.b3caa2f1fed4@nixpkgs.nixlore.dev>
References: <173430@nixpkgs.nixlore.dev> <173430.patch.b3caa2f1fed4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173430#discussion_r878866308
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchzip/tests.nix b/pkgs/build-support/fetchzip/tests.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  #extraPostFetch = testers.invalidateFetcherByDrvHash fetchzip {
> +  #  inherit url;
> +  #  sha256 = "sha256-UC8oJqojqpjqa72UpT0QTME+UwQhVVk5/d9mgRPDR20=";
> +  #  extraPostFetch = ''
> +  #    touch $out/afile
> +  #  '';
> +  #};

Was this left in by accident?

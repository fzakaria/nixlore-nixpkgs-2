From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrsync: init at unstable-2022-05-08
Date: Thu, 29 Dec 2022 09:50:37 +0000
Message-ID: <206395.rc1058851150@nixpkgs.nixlore.dev>
In-Reply-To: <206395.rc1057453165@nixpkgs.nixlore.dev>
References: <206395@nixpkgs.nixlore.dev> <206395.rc1057453165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206395#discussion_r1058851150
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/openrsync/default.nix b/pkgs/applications/networking/sync/openrsync/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://www.openrsync.org/";
> +    description = "BSD-licensed implementation of rsync";
> +    license = licenses.isc;
> +    maintainers = with maintainers; [ fgaz ];
> +    # https://github.com/kristapsdz/openrsync#portability
> +    # https://github.com/kristapsdz/oconfigure#readme
> +    platforms = with platforms; linux ++ freebsd ++ netbsd ++ openbsd;

`darwin.apple_sdk_11_0.callPackage` fixed it

From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libcoro: init version 0.6
Date: Mon, 10 Oct 2022 09:18:04 +0000
Message-ID: <194669.rc991076480@nixpkgs.nixlore.dev>
In-Reply-To: <194669.patch.add991d237b1@nixpkgs.nixlore.dev>
References: <194669@nixpkgs.nixlore.dev> <194669.patch.add991d237b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194669#discussion_r991076480
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcoro/default.nix b/pkgs/development/libraries/libcoro/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  #patches = [ ./cmake_install.patch ];
> +  #patchFlags = [ "-p2" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/jbaldwin/libcoro";
> +    description = "A C++20 coroutine library";
> +    license = licenses.asl20;
> +    platforms = platforms.all;

Remove this line. As it's not common to support all platforms.

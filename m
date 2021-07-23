From: "balodja" <balodja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OpenModelica 1.17.0 package
Date: Fri, 23 Jul 2021 16:53:27 +0000
Message-ID: <122828.rc675704720@nixpkgs.nixlore.dev>
In-Reply-To: <122828.rc675680466@nixpkgs.nixlore.dev>
References: <122828@nixpkgs.nixlore.dev> <122828.rc675680466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122828#discussion_r675704720
X-GitHub-Login: balodja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmodelica/omparser/default.nix b/pkgs/applications/science/misc/openmodelica/omparser/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ jre8 libuuid ];
> +
> +  patches = [ ./Makefile.in.patch ];
> +
> +  meta = with lib; {

What a shame. I even didn't check the buildability after made changes.

Thanks! Corrected. db6d195

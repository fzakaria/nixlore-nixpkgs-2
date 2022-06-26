From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8: Add libv8_monolith.a symbolic link
Date: Sun, 26 Jun 2022 16:39:01 +0000
Message-ID: <173082.rc906843933@nixpkgs.nixlore.dev>
In-Reply-To: <173082.rc906709462@nixpkgs.nixlore.dev>
References: <173082@nixpkgs.nixlore.dev> <173082.rc906709462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173082#discussion_r906843933
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/v8/8_x.nix b/pkgs/development/libraries/v8/8_x.nix
> @@ -148,6 +148,7 @@ stdenv.mkDerivation rec {
>      install -D d8 $out/bin/d8
>      install -D -m644 obj/libv8_monolith.a $out/lib/libv8.a
>      install -D -m644 icudtl.dat $out/share/v8/icudtl.dat
> +    ln -s libv8.a $out/lib/libv8_monolith.a

🤔 the file is only in the build directory, so the symlink should be rewritten. False alarm

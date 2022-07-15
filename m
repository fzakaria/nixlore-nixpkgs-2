From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protobuf: add cmake builder, protobuf3_2{0,1}: init
Date: Fri, 15 Jul 2022 10:11:50 +0000
Message-ID: <169497.rc922022343@nixpkgs.nixlore.dev>
In-Reply-To: <169497.patch.b35b2335da96@nixpkgs.nixlore.dev>
References: <169497@nixpkgs.nixlore.dev> <169497.patch.b35b2335da96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169497#discussion_r922022343
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic-v3-cmake.nix b/pkgs/development/libraries/protobuf/generic-v3-cmake.nix
> @@ -0,0 +1,107 @@
> [...]
> +      longDescription = ''
> +        Protocol Buffers are a way of encoding structured data in an efficient
> +        yet extensible format. Google uses Protocol Buffers for almost all of
> +        its internal RPC protocols and file formats.
> +      '';
> +      license = lib.licenses.bsd3;
> +      platforms = lib.platforms.unix;
> +      homepage = "https://developers.google.com/protocol-buffers/";

We should set meta.maintainers

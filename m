From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mir: init at 2.11.0
Date: Wed, 28 Dec 2022 23:47:50 +0000
Message-ID: <207534.rc1058652719@nixpkgs.nixlore.dev>
In-Reply-To: <207534.rc1058383185@nixpkgs.nixlore.dev>
References: <207534@nixpkgs.nixlore.dev> <207534.rc1058383185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207534#discussion_r1058652719
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mir/default.nix b/pkgs/servers/mir/default.nix
> @@ -0,0 +1,126 @@
> [...]
> +, eglexternalplatform
> +, doxygen
> +, libxslt
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "mir";
> +  version = "2.10.0";

Oh you're right, good point https://github.com/MirServer/mir/issues/1744

I guess we'll have to add Mir 1.X with qtmir in a separate PR. Since Mir can be used outside of qtmir, we would start here with package the most recent version

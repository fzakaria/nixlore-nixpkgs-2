From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screentest: init at unstable-2021-05-10
Date: Fri, 28 Jul 2023 22:25:53 +0000
Message-ID: <244757.rc1278135089@nixpkgs.nixlore.dev>
In-Reply-To: <244757@nixpkgs.nixlore.dev>
References: <244757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244757#discussion_r1278135089
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/screentest/default.nix b/pkgs/applications/graphics/screentest/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  preConfigure = "./autogen.sh";
> +
> +  nativeBuildInputs = [
> +    autoconf
> +    automake
> +    intltool
> +    libtool

libtool can also be removed

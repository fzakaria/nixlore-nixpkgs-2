From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add systemverilog plugin to yosys
Date: Fri, 19 Aug 2022 18:53:00 +0000
Message-ID: <173225.rc950483621@nixpkgs.nixlore.dev>
In-Reply-To: <173225.patch.3db955db9188@nixpkgs.nixlore.dev>
References: <173225@nixpkgs.nixlore.dev> <173225.patch.3db955db9188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173225#discussion_r950483621
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/surelog/default.nix b/pkgs/applications/science/logic/surelog/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    libuuid
> +    openjdk11

the jdk and python packages need to be in the nativeBuildInputs, as they are only needed at build time.

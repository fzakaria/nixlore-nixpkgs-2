From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] magnifier: init (and new maintainer)
Date: Sat, 27 Aug 2022 15:58:27 +0000
Message-ID: <188449.rc956597152@nixpkgs.nixlore.dev>
In-Reply-To: <188449.rc956581592@nixpkgs.nixlore.dev>
References: <188449@nixpkgs.nixlore.dev> <188449.rc956581592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188449#discussion_r956597152
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/magnifier/default.nix b/pkgs/tools/security/magnifier/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  patches = [ ./CMakeLists.txt.patch ];
> +
> +  nativeBuildInputs = [
> +    llvmPackages_14.lld
> +    cmake
> +  ];
> +
> +  enableParallelBuilding = true;

applied

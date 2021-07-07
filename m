From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] yggdrasil: add 0.4
Date: Wed, 07 Jul 2021 11:06:39 +0000
Message-ID: <129326.rc665269913@nixpkgs.nixlore.dev>
In-Reply-To: <129326.r700871990@nixpkgs.nixlore.dev>
References: <129326@nixpkgs.nixlore.dev> <129326.r700871990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129326#discussion_r665269913
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/yggdrasil/0.4.nix b/pkgs/tools/networking/yggdrasil/0.4.nix
> @@ -0,0 +1,41 @@
> [...]
> +  buildFlagsArray = ''
> +    -ldflags=
> +      -X github.com/yggdrasil-network/yggdrasil-go/src/version.buildVersion=${version}
> +      -X github.com/yggdrasil-network/yggdrasil-go/src/version.buildName=${pname}
> +      -s -w
> +  '';
> +
> +  passthru.tests.basic = nixosTests.yggdrasil;

Isn't this just testing 0.3?

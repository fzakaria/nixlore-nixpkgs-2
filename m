From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libroadrunner: init at 2.2.0
Date: Fri, 22 Apr 2022 09:06:46 +0000
Message-ID: <167701.rc855956624@nixpkgs.nixlore.dev>
In-Reply-To: <167701.patch.5844929ea309@nixpkgs.nixlore.dev>
References: <167701@nixpkgs.nixlore.dev> <167701.patch.5844929ea309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167701#discussion_r855956624
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libroadrunner/roadrunner-deps.nix b/pkgs/development/libraries/libroadrunner/roadrunner-deps.nix
> @@ -0,0 +1,34 @@
> [...]
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"
> +  ];
> +
> +  hardeningDisable = [ "format" ];
> +
> +
> +  nativeBuildInputs = [ cmake gcc ];

```suggestion

  nativeBuildInputs = [ cmake ];
```
gcc is part of the stdenv.

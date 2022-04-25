From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libroadrunner: init at 2.2.0
Date: Mon, 25 Apr 2022 13:20:16 +0000
Message-ID: <167701.rc857618562@nixpkgs.nixlore.dev>
In-Reply-To: <167701.patch.5844929ea309@nixpkgs.nixlore.dev>
References: <167701@nixpkgs.nixlore.dev> <167701.patch.5844929ea309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167701#discussion_r857618562
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libroadrunner/roadrunner-deps.nix b/pkgs/development/libraries/libroadrunner/roadrunner-deps.nix
> @@ -0,0 +1,33 @@
> [...]
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"
> +  ];
> +
> +  hardeningDisable = [ "format" ];
> +
> +
> +  nativeBuildInputs = [ cmake ];

```suggestion
  hardeningDisable = [ "format" ];

  nativeBuildInputs = [ cmake ];
```

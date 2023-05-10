From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kemai: init at 0.9.2
Date: Wed, 10 May 2023 13:31:01 +0000
Message-ID: <229676.rc1189917112@nixpkgs.nixlore.dev>
In-Reply-To: <229676.patch.f6b492d48a86@nixpkgs.nixlore.dev>
References: <229676@nixpkgs.nixlore.dev> <229676.patch.f6b492d48a86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229676#discussion_r1189917112
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kemai/default.nix b/pkgs/applications/misc/kemai/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    spdlog
> +  ];
> +  cmakeFlags = [ "-DUSE_CONAN=OFF" ];
> +  patches = [ ./cmake.patch ];
> +
> +  nativeBuildInputs = [ cmake wrapQtAppsHook ];
> +
> +  passthru = { updateScript = nix-update-script { }; };

```suggestion
  passthru = { 
    updateScript = nix-update-script { }; 
  };
```

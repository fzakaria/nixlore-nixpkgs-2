From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] googleearth-pro: init at 7.3.3.7786
Date: Sun, 11 Apr 2021 14:19:48 +0000
Message-ID: <119095.rc611195810@nixpkgs.nixlore.dev>
In-Reply-To: <119095.patch.af7ac408a197@nixpkgs.nixlore.dev>
References: <119095@nixpkgs.nixlore.dev> <119095.patch.af7ac408a197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119095#discussion_r611195810
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/googleearth-pro/default.nix b/pkgs/applications/misc/googleearth-pro/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +    inherit sha256;
> +  };
> +
> +  phases = [ "unpackPhase" "installPhase" "checkPhase" ];
> +
> +  doCheck = true;
> +
> +  buildInputs = [ dpkg ];

```suggestion
  nativeBuildInputs = [ dpkg ];
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kaffeine: init at 2.0.18
Date: Sun, 31 Oct 2021 13:07:32 +0000
Message-ID: <143985.rc739808717@nixpkgs.nixlore.dev>
In-Reply-To: <143985.patch.eec72430631c@nixpkgs.nixlore.dev>
References: <143985@nixpkgs.nixlore.dev> <143985.patch.eec72430631c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143985#discussion_r739808717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kaffeine/default.nix b/pkgs/applications/video/kaffeine/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    hash = "sha256-FOaS9gkzkHglbsNBNMwjzbHCNQg3Mbf+9so/Vfbaquc=";
> +  };
> +  nativeBuildInputs = [
> +    cmake
> +    extra-cmake-modules
> +    wrapQtAppsHook
> +  ];
> +  buildInputs = [

```suggestion
  ];

  buildInputs = [
```

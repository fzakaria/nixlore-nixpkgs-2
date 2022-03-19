From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pipecontrol: init at 0.2.2
Date: Sat, 19 Mar 2022 19:49:33 +0000
Message-ID: <164808.rc830520713@nixpkgs.nixlore.dev>
In-Reply-To: <164808.patch.01d5f5c324c8@nixpkgs.nixlore.dev>
References: <164808@nixpkgs.nixlore.dev> <164808.patch.01d5f5c324c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164808#discussion_r830520713
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pipecontrol/default.nix b/pkgs/applications/audio/pipecontrol/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  };
> +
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

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nrf-command-line-tools: init at 10.16.0 , segger-jlink: init at 7.66
Date: Thu, 23 Jun 2022 11:54:11 +0000
Message-ID: <178667.rc904927361@nixpkgs.nixlore.dev>
In-Reply-To: <178667.patch.2c7830806174@nixpkgs.nixlore.dev>
References: <178667@nixpkgs.nixlore.dev> <178667.patch.2c7830806174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178667#discussion_r904927361
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/nrf-command-line-tools/default.nix b/pkgs/development/tools/misc/nrf-command-line-tools/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +  buildInputs = [ udev libusb ];
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  outputs = [ "out" ];
> +

```suggestion
```

thats the default

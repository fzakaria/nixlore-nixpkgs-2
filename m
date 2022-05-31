From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] new-lg4ff: init at 0.3.3
Date: Tue, 31 May 2022 09:58:42 +0000
Message-ID: <174956.rc885445053@nixpkgs.nixlore.dev>
In-Reply-To: <174956.patch.8dcba104aa32@nixpkgs.nixlore.dev>
References: <174956@nixpkgs.nixlore.dev> <174956.patch.8dcba104aa32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174956#discussion_r885445053
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/new-lg4ff/default.nix b/pkgs/os-specific/linux/new-lg4ff/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    "KVERSION=${kernel.modDirVersion}"
> +    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Experimental Logitech force feedback module for Linux";
> +    homepage = "https://github.com/berarma/new-lg4ff";
> +    license = licenses.gpl2;

```suggestion
    license = licenses.gpl2Only;
```

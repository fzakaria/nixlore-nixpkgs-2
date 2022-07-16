From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libuiohook: init at 1.2.2
Date: Sat, 16 Jul 2022 00:29:04 +0000
Message-ID: <181660.rc922588895@nixpkgs.nixlore.dev>
In-Reply-To: <181660.patch.4f82bcc82254@nixpkgs.nixlore.dev>
References: <181660@nixpkgs.nixlore.dev> <181660.patch.4f82bcc82254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181660#discussion_r922588895
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libuiohook/default.nix b/pkgs/development/libraries/libuiohook/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    description = "A C library to provide global keyboard and mouse hooks from userland";
> +    homepage = "https://github.com/kwhat/libuiohook";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ anoa ];
> +  };
> +
> +  passthru.tests = { libuiohook = nixosTests.libuiohook; };

```suggestion
  passthru.tests.libuiohook = nixosTests.libuiohook;
```

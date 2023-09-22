From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tuxedo-rs: init at 0.2.2
Date: Fri, 22 Sep 2023 00:48:30 +0000
Message-ID: <231384.rc1333744511@nixpkgs.nixlore.dev>
In-Reply-To: <231384.patch.c9e2bc6920c0@nixpkgs.nixlore.dev>
References: <231384@nixpkgs.nixlore.dev> <231384.patch.c9e2bc6920c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231384#discussion_r1333744511
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-rs/default.nix b/pkgs/os-specific/linux/tuxedo-rs/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +      An alternative to the TUXEDO Control Center daemon.
> +
> +      Contains the following binaries:
> +      - tailord: Daemon handling fan, keyboard and general HW support for Tuxedo laptops
> +      - tailor: CLI
> +    '';
> +    homepage = "https://github.com/AaronErhardt/tuxedo-rs";
> +    license = licenses.gpl2Only;

```suggestion
    license = licenses.gpl2Plus;
```

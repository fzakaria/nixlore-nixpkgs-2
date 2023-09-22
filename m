From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tuxedo-rs: init at 0.2.2
Date: Fri, 22 Sep 2023 00:46:23 +0000
Message-ID: <231384.rc1333743572@nixpkgs.nixlore.dev>
In-Reply-To: <231384@nixpkgs.nixlore.dev>
References: <231384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231384#discussion_r1333743572
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tailor_gui/default.nix b/pkgs/os-specific/linux/tailor_gui/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  meta = with lib; {
> +    description = "Rust GUI for interacting with hardware from TUXEDO Computers";
> +    longDescription = ''
> +      An alternative to the TUXEDO Control Center (https://www.tuxedocomputers.com/en/TUXEDO-Control-Center.tuxedo),
> +      written in Rust.
> +    '';
> +    homepage = "https://github.com/AaronErhardt/tuxedo-rs";
> +    license = licenses.gpl2Only;

[Cargo.toml](https://github.com/AaronErhardt/tuxedo-rs/blob/a1338dba111b422b5fc6dcb9c710b61a9594a191/tailord/Cargo.toml#L6) seems to suggest this

```suggestion
    license = licenses.gpl2Plus;
```

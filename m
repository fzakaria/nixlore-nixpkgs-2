From: "maydayv7" <maydayv7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Package the (Pop!_OS) COSMIC Desktop Environment
Date: Sun, 12 Dec 2021 06:51:05 +0000
Message-ID: <144411.rc767231484@nixpkgs.nixlore.dev>
In-Reply-To: <144411.patch.69043baca045@nixpkgs.nixlore.dev>
References: <144411@nixpkgs.nixlore.dev> <144411.patch.69043baca045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144411#discussion_r767231484
X-GitHub-Login: maydayv7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/pop-launcher/default.nix b/pkgs/desktops/gnome/core/pop-launcher/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  buildInputs = [ openssl gtk3 ];
> +
> +  installFlags = [ "BASE_PATH=$(out)" ];
> +
> +  meta = with lib; {
> +    description = "Modular IPC-based desktop launcher service for Pop!_OS";
> +    maintainers = with maintainers; [ Enzime ];
> +    license = licenses.gpl3;

```suggestion
    license = licenses.mpl20;
```

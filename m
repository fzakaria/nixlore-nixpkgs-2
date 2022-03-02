From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrobox: init at 1.2.13
Date: Wed, 02 Mar 2022 12:08:50 +0000
Message-ID: <160251.rc817630018@nixpkgs.nixlore.dev>
In-Reply-To: <160251.patch.c2fc98a4aa14@nixpkgs.nixlore.dev>
References: <160251@nixpkgs.nixlore.dev> <160251.patch.c2fc98a4aa14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160251#discussion_r817630018
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/distrobox/default.nix b/pkgs/applications/virtualization/distrobox/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    ./install -p $out/bin
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Wrapper around podman or docker to create and start containers";
> +    longDescription = "Use any linux distribution inside your terminal. Enable both backward and forward compatibility with software and freedom to use whatever distribution you’re more comfortable with";

Break longDescription into lines, 80-char limit.

```suggestion
    longDescription = ''
      Use any linux distribution inside your terminal. Enable both backward and forward compatibility with 
      software and freedom to use whatever distribution you’re more comfortable with
    '';
```

(GitHub code suggestion is horrible, but you get the idea.)

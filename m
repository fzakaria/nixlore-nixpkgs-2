From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helvum: 0.3.1 -> 0.3.2
Date: Fri, 24 Dec 2021 06:03:28 +0000
Message-ID: <150157.rc774887302@nixpkgs.nixlore.dev>
In-Reply-To: <150157.patch.e81875ded2af@nixpkgs.nixlore.dev>
References: <150157@nixpkgs.nixlore.dev> <150157.patch.e81875ded2af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150157#discussion_r774887302
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/helvum/default.nix b/pkgs/applications/audio/helvum/default.nix
> @@ -1,47 +1,73 @@
> [...]
> +  '';
>  
>    meta = with lib; {
>      description = "A GTK patchbay for pipewire";
>      homepage = "https://gitlab.freedesktop.org/ryuukyu/helvum";
>      license = licenses.gpl3Only;
>      maintainers = with maintainers; [ fufexan ];
> +    platforms = lib.platforms.linux;

```suggestion
    platforms = platforms.linux;
```

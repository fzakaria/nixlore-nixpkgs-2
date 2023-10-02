From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-x: init at v2023.10.06
Date: Mon, 02 Oct 2023 17:29:44 +0000
Message-ID: <258301.rc1342966826@nixpkgs.nixlore.dev>
In-Reply-To: <258301.rc1342901213@nixpkgs.nixlore.dev>
References: <258301@nixpkgs.nixlore.dev> <258301.rc1342901213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258301#discussion_r1342966826
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dosbox-x/default.nix b/pkgs/applications/emulators/dosbox-x/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    glib
> +    libpcap
> +    libpng
> +    libslirp
> +    libXext
> +    libxkbfile
> +    libXrandr
> +    nasm

```
checking for nasm... no
configure: WARNING: NASM (netwide assembler) not found, you will not be able to compile the external x86 .asm files if they are modified
```

I think it's perhaps more useful for development but I'm open to omitting it from the build inputs if you prefer. Definitely can move to nativebuildinputs.

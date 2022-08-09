From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colemak-dh: init at unstable-2022-08-07
Date: Tue, 09 Aug 2022 22:52:47 +0000
Message-ID: <185664.rc941866429@nixpkgs.nixlore.dev>
In-Reply-To: <185664.patch.46a27a657237@nixpkgs.nixlore.dev>
References: <185664@nixpkgs.nixlore.dev> <185664.patch.46a27a657237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185664#discussion_r941866429
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/colemak-dh/default.nix b/pkgs/data/misc/colemak-dh/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nativeBuildInputs = [ gzip ];
> +
> +  installPhase = ''
> +    mkdir -p $out/share/keymaps/i386/
> +    gzip -r .
> +    cp -r ./console $out/share/keymaps/i386/colemak
> +  '';
> +

```suggestion
```

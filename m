From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blockbench-electron: init at 3.7.5
Date: Thu, 11 Feb 2021 20:31:09 +0000
Message-ID: <112679.rc574806953@nixpkgs.nixlore.dev>
In-Reply-To: <112679.patch.c48b1b395655@nixpkgs.nixlore.dev>
References: <112679@nixpkgs.nixlore.dev> <112679.patch.c48b1b395655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112679#discussion_r574806953
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/blockbench-electron/default.nix b/pkgs/applications/graphics/blockbench-electron/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ stdenv.cc.cc ]}"
> +  '';
> +
> +  meta = with lib; {
> +    description = "A boxy 3D model editor powered by Electron";
> +    homepage = "https://blockbench.net/";
> +    license = licenses.gpl3Only;
> +    maintainers = [ lib.maintainers.ronthecookie ];

```suggestion
    maintainers = [ maintainers.ronthecookie ];
```

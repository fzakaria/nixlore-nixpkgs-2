From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blockbench-electron: init at 3.7.5
Date: Fri, 12 Feb 2021 08:40:13 +0000
Message-ID: <112679.rc575062342@nixpkgs.nixlore.dev>
In-Reply-To: <112679.rc574312807@nixpkgs.nixlore.dev>
References: <112679@nixpkgs.nixlore.dev> <112679.rc574312807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112679#discussion_r575062342
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/blockbench-electron/default.nix b/pkgs/applications/graphics/blockbench-electron/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ stdenv.cc.cc ]}"
> +  '';
> +
> +  meta = with lib; {
> +    description = "A boxy 3D model editor powered by Electron";
> +    homepage = "https://blockbench.net/";
> +    license = licenses.gpl3Only;
> +    maintainers = [ "ronthecookie" ];

Missed that since I marked it as resolved. Oopsie.

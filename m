From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blockbench-electron: init at 3.7.5
Date: Thu, 11 Feb 2021 08:20:20 +0000
Message-ID: <112679.rc574313922@nixpkgs.nixlore.dev>
In-Reply-To: <112679.rc574312807@nixpkgs.nixlore.dev>
References: <112679@nixpkgs.nixlore.dev> <112679.rc574312807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112679#discussion_r574313922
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

Oh, oops - ~~is it okay to add myself in the same PR or is that bad?~~ I'll add myself once everything else is good so I don't have to fight git more.

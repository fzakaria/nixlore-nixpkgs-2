From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autotiling: init at 1.1
Date: Sat, 01 Aug 2020 02:53:21 +0000
Message-ID: <94203.rc463912086@nixpkgs.nixlore.dev>
In-Reply-To: <94203.rc462812533@nixpkgs.nixlore.dev>
References: <94203@nixpkgs.nixlore.dev> <94203.rc462812533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94203#discussion_r463912086
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/autotiling/default.nix b/pkgs/misc/autotiling/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  propagatedBuildInputs = [ i3ipc importlib-metadata ];
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/nwg-piotr/autotiling";
> +    description = "Script for sway and i3 to automatically switch the horizontal / vertical window split orientation";
> +    license = licenses.gpl3;

done and pushed correctly i think (first time doing that)

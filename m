From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autotiling: init at 1.1
Date: Thu, 30 Jul 2020 07:47:39 +0000
Message-ID: <94203.rc462812533@nixpkgs.nixlore.dev>
In-Reply-To: <94203.patch.f0e0df37a224@nixpkgs.nixlore.dev>
References: <94203@nixpkgs.nixlore.dev> <94203.patch.f0e0df37a224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94203#discussion_r462812533
X-GitHub-Login: sikmir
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

```suggestion
    license = licenses.gpl3Plus;
```
See https://github.com/nwg-piotr/autotiling/blob/126c07da532fd58df0af86f9f1741e29d6bf2db9/setup.cfg#L13

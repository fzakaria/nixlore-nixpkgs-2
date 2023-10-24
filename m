From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] owncloud-client: 4.2.0 -> 5.0.0
Date: Tue, 24 Oct 2023 22:59:11 +0000
Message-ID: <259634.rc1370910475@nixpkgs.nixlore.dev>
In-Reply-To: <259634.patch.0c1b3cb64aeb@nixpkgs.nixlore.dev>
References: <259634@nixpkgs.nixlore.dev> <259634.patch.0c1b3cb64aeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259634#discussion_r1370910475
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kd/kdsingleapplication/package.nix b/pkgs/by-name/kd/kdsingleapplication/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ qt6.qtbase ];
> +
> +  cmakeFlags = [ "-DKDSingleApplication_QT6=true" ];
> +  dontWrapQtApps = true;
> +
> +  meta = with lib; {
> +    description = " KDAB's helper class for single-instance policy applications";

```suggestion
    description = "KDAB's helper class for single-instance policy applications";
```

From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-vlc: 3.0.11115 -> 3.0.12118
Date: Tue, 04 May 2021 17:12:42 +0000
Message-ID: <121710.rc625959950@nixpkgs.nixlore.dev>
In-Reply-To: <121710.patch.3b49d49bd2ee@nixpkgs.nixlore.dev>
References: <121710@nixpkgs.nixlore.dev> <121710.patch.3b49d49bd2ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121710#discussion_r625959950
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-vlc/default.nix b/pkgs/development/python-modules/python-vlc/default.nix
> @@ -28,10 +28,13 @@ buildPythonPackage rec {
> [...]
> +
>    meta = with lib; {
> -    homepage = "https://wiki.videolan.org/PythonBinding";
> -    maintainers = with maintainers; [ tbenst ];
>      description = "Python bindings for VLC, the cross-platform multimedia player and framework";
> +    homepage = "https://wiki.videolan.org/PythonBinding";
>      license = licenses.lgpl21Plus;
> +    maintainers = with maintainers; [ tbenst ];

Maybe add yourself as maintainer if you'd like?

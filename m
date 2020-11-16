From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: add new 'seccomp' library
Date: Mon, 16 Nov 2020 09:50:48 +0000
Message-ID: <103952.rc524046337@nixpkgs.nixlore.dev>
In-Reply-To: <103952@nixpkgs.nixlore.dev>
References: <103952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103952#discussion_r524046337
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libseccomp/python.nix b/pkgs/development/libraries/libseccomp/python.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  nativeBuildInputs = with pythonPackages; [ cython ];
> +  buildInputs = [ libseccomp ];
> +
> +  unpackCmd = "tar xf $curSrc";
> +  doInstallCheck = true;
> +
> +  patchPhase = ''

postPatch

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.bsdiff4: init at 1.2.0
Date: Mon, 03 Aug 2020 20:49:45 +0000
Message-ID: <94622.rc464654688@nixpkgs.nixlore.dev>
In-Reply-To: <94622.patch.f408eda3d3b3@nixpkgs.nixlore.dev>
References: <94622@nixpkgs.nixlore.dev> <94622.patch.f408eda3d3b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94622#discussion_r464654688
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bsdiff4/default.nix b/pkgs/development/python-modules/bsdiff4/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  checkPhase = ''
> +    mv bsdiff4 _bsdiff4
> +    python -c 'import bsdiff4; bsdiff4.test()'
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "binary diff and patch using the BSDIFF4-format";
> +    homepage = https://github.com/ilanschnell/bsdiff4;

rfc 45
```suggestion
    homepage = "https://github.com/ilanschnell/bsdiff4";
```

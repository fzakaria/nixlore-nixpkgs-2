From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pywb: Init at 2.7.4
Date: Mon, 07 Aug 2023 23:11:51 +0000
Message-ID: <189950.rc1286449852@nixpkgs.nixlore.dev>
In-Reply-To: <189950.patch.70b22cc113be@nixpkgs.nixlore.dev>
References: <189950@nixpkgs.nixlore.dev> <189950.patch.70b22cc113be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189950#discussion_r1286449852
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py3amf/default.nix b/pkgs/development/python-modules/py3amf/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "sha256-bawtNKCdr1NR5lTozcMCazVgpttJjBfNzIQyKzFJlSw=";
> +  };
> +
> +  propagatedBuildInputs = [ defusedxml ];
> +
> +  meta = with lib; {
> +    description = "AMF (Action Message Format) support for Python 3";
> +    homepage = https://github.com/StdCarrot/Py3AMF;

```suggestion
    homepage = "https://github.com/StdCarrot/Py3AMF";
```

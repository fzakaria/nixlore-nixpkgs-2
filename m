From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.bpycv: init at 0.2.43
Date: Fri, 07 Jan 2022 21:54:04 +0000
Message-ID: <153896.rc780550452@nixpkgs.nixlore.dev>
In-Reply-To: <153896.patch.424073c2cd43@nixpkgs.nixlore.dev>
References: <153896@nixpkgs.nixlore.dev> <153896.patch.424073c2cd43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153896#discussion_r780550452
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bbox/default.nix b/pkgs/development/python-modules/bbox/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "sha256-ucR7mg9eubEefjC7ratEgrb9h++a26z8KV38n3N2kcw=";
> +  };
> +
> +  propagatedBuildInputs = [ pyquaternion ];
> +
> +  meta = with lib; {
> +    description = "Python library for 2D/3D bounding boxes";
> +    homepage = "https://pypi.org/project/bbox/";

```suggestion
    homepage = "https://github.com/varunagrawal/bbox";
```

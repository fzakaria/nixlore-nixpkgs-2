From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tftpy: init 0.8.2
Date: Sun, 28 May 2023 01:51:12 +0000
Message-ID: <234534.rc1208245040@nixpkgs.nixlore.dev>
In-Reply-To: <234534.patch.29504a335420@nixpkgs.nixlore.dev>
References: <234534@nixpkgs.nixlore.dev> <234534.patch.29504a335420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234534#discussion_r1208245040
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tftpy/default.nix b/pkgs/development/python-modules/tftpy/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Pure Python TFTP library";
> +    homepage = "https://github.com/msoulier/tftpy";
> +    changelog = "https://github.com/msoulier/tftpy/releases/tag/${version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ otavio ];
> +  };

```suggestion
  meta = {
    description = "Pure Python TFTP library";
    homepage = "https://github.com/msoulier/tftpy";
    changelog = "https://github.com/msoulier/tftpy/releases/tag/${version}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ otavio ];
  };
```

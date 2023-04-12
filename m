From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.bytewax: init at 0.15.1
Date: Wed, 12 Apr 2023 16:52:26 +0000
Message-ID: <219366.rc1164399623@nixpkgs.nixlore.dev>
In-Reply-To: <219366.patch.28b1c0c057b8@nixpkgs.nixlore.dev>
References: <219366@nixpkgs.nixlore.dev> <219366.patch.28b1c0c057b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219366#discussion_r1164399623
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bytewax/default.nix b/pkgs/development/python-modules/bytewax/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  pythonImportsCheck = [ "bytewax" ];
> +
> +  meta = with lib; {
> +    description = "Python Stream Processing";
> +    homepage = "https://github.com/bytewax/bytewax";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ mslingsby kfollesdal ];

```suggestion
    maintainers = with maintainers; [ mslingsby kfollesdal ];
    # mismatched type expected u8, found i8
    broken = stdenv.isAarch64;
```

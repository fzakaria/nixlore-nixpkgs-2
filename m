From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wg-bond: init at 0.2.0
Date: Sat, 08 Aug 2020 17:14:04 +0000
Message-ID: <94864.rc467485112@nixpkgs.nixlore.dev>
In-Reply-To: <94864.patch.d9f98bbe3c40@nixpkgs.nixlore.dev>
References: <94864@nixpkgs.nixlore.dev> <94864.patch.d9f98bbe3c40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94864#discussion_r467485112
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/wg-bond/default.nix b/pkgs/applications/networking/wg-bond/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +      lib.makeBinPath [ wireguard-tools ]
> +    }
> +  '';
> +
> +  meta = with lib; {
> +    description = "Wireguard configuration manager";
> +    homepage = "https://gitlab.com/cab404/wg-bond";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```
See @jtojnar 's announcement in https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206

Looks like this one can do later versions too:
https://gitlab.com/cab404/wg-bond/-/blob/master/LICENSE#L640

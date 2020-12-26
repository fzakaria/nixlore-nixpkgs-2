From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naabu: init at 2.0.3
Date: Sat, 26 Dec 2020 11:36:50 +0000
Message-ID: <107615.rc548973905@nixpkgs.nixlore.dev>
In-Reply-To: <107615.patch.79b930dc1242@nixpkgs.nixlore.dev>
References: <107615@nixpkgs.nixlore.dev> <107615.patch.79b930dc1242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107615#discussion_r548973905
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/naabu/default.nix b/pkgs/tools/security/naabu/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    sha256 = "05iybf7q3y0piyw202yzld89fiz2dv2pmnpm1pd905phk5a23n1x";
> +  };
> +
> +  vendorSha256 = "111qvkqdcdgir3dz267xckzlnfx72flnyi7ki7fa6ml7mkfyf70y";
> +
> +  buildInputs = [ libpcap ];
> +
> +  preBuild = "mv v2/* .";

```suggestion
  preBuild = ''
    mv v2/* .
  '';
```

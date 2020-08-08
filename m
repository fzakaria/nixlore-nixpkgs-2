From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wg-bond: init at 0.2.0
Date: Sat, 08 Aug 2020 17:09:10 +0000
Message-ID: <94864.rc467484718@nixpkgs.nixlore.dev>
In-Reply-To: <94864.patch.d9f98bbe3c40@nixpkgs.nixlore.dev>
References: <94864@nixpkgs.nixlore.dev> <94864.patch.d9f98bbe3c40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94864#discussion_r467484718
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/wg-bond/default.nix b/pkgs/applications/networking/wg-bond/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    wrapProgram $out/bin/wg-bond --set PATH ${
> +      lib.makeBinPath [ wireguard-tools ]
> +    }
> +  '';
> +
> +  meta = with lib; {
> +    description = "Wireguard configuration manager";
> +    homepage = "https://gitlab.com/cab404/wg-bond";

```suggestion
    homepage = "https://gitlab.com/cab404/wg-bond";
    changelog = "https://gitlab.com/cab404/wg-bond/-/releases#v${version}";
```
Optional, but nice since then @r-ryantm will link to it directly in PR descriptions for version bumps.

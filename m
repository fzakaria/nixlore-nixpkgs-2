From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quiet: init at 2.3.2
Date: Thu, 14 Nov 2024 17:05:17 +0000
Message-ID: <254839.rc1842600758@nixpkgs.nixlore.dev>
In-Reply-To: <254839.patch.923e00d5df2d@nixpkgs.nixlore.dev>
References: <254839@nixpkgs.nixlore.dev> <254839.patch.923e00d5df2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254839#discussion_r1842600758
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quiet/package.nix b/pkgs/by-name/qu/quiet/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  extraInstallCommands = ''
> +    mv $out/bin/quiet-${version} $out/bin/${pname}
> +  '';
> +
> +  meta = {
> +    description = "A private, p2p alternative to Slack and Discord built on Tor & IPFS";

```suggestion
    description = "Private, p2p alternative to Slack and Discord built on Tor & IPFS";
```

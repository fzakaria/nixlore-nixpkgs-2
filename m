From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] bloodhound-python: init at 1.0.1
Date: Wed, 05 Jul 2023 20:09:19 +0000
Message-ID: <241748.rc1253596130@nixpkgs.nixlore.dev>
In-Reply-To: <241748@nixpkgs.nixlore.dev>
References: <241748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241748#discussion_r1253596130
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bloodhound-python/default.nix b/pkgs/tools/security/bloodhound-python/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +      description = "Python based ingestor for BloodHound, based on Impacket.";
> +      homepage = "https://github.com/fox-it/BloodHound.py";
> +      platforms = [ "x86_64-linux" ];

The platform support will be defined by the dependencies most likely.

```suggestion

```

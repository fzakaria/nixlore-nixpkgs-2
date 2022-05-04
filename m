From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protonvpn-cli: 2.2.6 -> 3.11.1, protonvpn-cli_2: init at 2.2.11
Date: Wed, 04 May 2022 22:07:21 +0000
Message-ID: <170726.rc865424356@nixpkgs.nixlore.dev>
In-Reply-To: <170726.patch.ac247e0885f8@nixpkgs.nixlore.dev>
References: <170726@nixpkgs.nixlore.dev> <170726.patch.ac247e0885f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170726#discussion_r865424356
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonvpn-cli/2.nix b/pkgs/applications/networking/protonvpn-cli/2.nix
> @@ -0,0 +1,41 @@
> [...]
> +      iptables
> +    ];
> +
> +  # No tests
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Linux command-line client for ProtonVPN (uses openvpn)";

```suggestion
    description = "Linux command-line client for ProtonVPN using openvpn";
```

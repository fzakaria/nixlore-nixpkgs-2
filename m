From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lokinet: init at 0.9.9
Date: Tue, 31 May 2022 14:31:52 +0000
Message-ID: <175335.rc885717374@nixpkgs.nixlore.dev>
In-Reply-To: <175335.patch.69e1e00ebbdf@nixpkgs.nixlore.dev>
References: <175335@nixpkgs.nixlore.dev> <175335.patch.69e1e00ebbdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175335#discussion_r885717374
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/lokinet.nix b/nixos/modules/services/networking/lokinet.nix
> @@ -0,0 +1,144 @@
> [...]
> +
> +          network.exit-node = [ "example.loki" "example2.loki" ];
> +        }
> +      '';
> +      description = ''
> +        Configuration for Lokinet.
> +        Currently, the best way to view which settings are available is by
> +        generating a config file using `lokinet -g`.

```suggestion
        Currently, the best way to view the available settings are available is by
        generating a config file using `lokinet -g`.
```

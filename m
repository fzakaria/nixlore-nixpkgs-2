From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-sachet: init at 0.3.1
Date: Tue, 23 Aug 2022 03:23:13 +0000
Message-ID: <129753.rc952114582@nixpkgs.nixlore.dev>
In-Reply-To: <129753.patch.3ade72d0ef66@nixpkgs.nixlore.dev>
References: <129753@nixpkgs.nixlore.dev> <129753.patch.3ade72d0ef66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129753#discussion_r952114582
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/sachet.nix b/nixos/modules/services/monitoring/prometheus/sachet.nix
> @@ -0,0 +1,92 @@
> [...]
> +              provider = "twilio";
> +              to = [ "+33123456789" ];
> +              text = "{{ template \"message\" . }}";
> +            }];
> +          }
> +        '';
> +        description = ''
> +          Sachet configuration's as a nix attribute set.

Stole this from Postgres, maybe it sounds better?

```suggestion
          Sachet's configuration, specified as an attribute set.
```

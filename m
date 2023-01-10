From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] changedetection-io: remove podman.defaultNetwork.dnsname.enable
Date: Tue, 10 Jan 2023 15:44:36 +0000
Message-ID: <209927.rc1065944451@nixpkgs.nixlore.dev>
In-Reply-To: <209927.patch.f851fbc19fa2@nixpkgs.nixlore.dev>
References: <209927@nixpkgs.nixlore.dev> <209927.patch.f851fbc19fa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209927#discussion_r1065944451
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/changedetection-io.nix b/nixos/modules/services/web-apps/changedetection-io.nix
> @@ -214,7 +214,6 @@ in
>            };
>          })
>        ];
> -      podman.defaultNetwork.dnsname.enable = true;
>      };

```suggestion
      podman.defaultNetwork.settings.dns_enabled = true;
    };
```

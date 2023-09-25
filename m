From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: add declarative profiles
Date: Mon, 25 Sep 2023 10:31:35 +0000
Message-ID: <254647.rc1335700693@nixpkgs.nixlore.dev>
In-Reply-To: <254647.patch.a316aa58d9cd@nixpkgs.nixlore.dev>
References: <254647@nixpkgs.nixlore.dev> <254647.patch.a316aa58d9cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254647#discussion_r1335700693
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -379,6 +380,56 @@ in {
> [...]
> +              };
> +            };
> +          };
> +          description = lib.mdDoc ''
> +            Declaratively define NetworkManager profiles. You can find information about the genrated file format [here](https://access.redhat.com/documentation/en-us/red_hat_enterprise_linux/8/html/configuring_and_managing_networking/assembly_networkmanager-connection-profiles-in-keyfile-format_configuring-and-managing-networking).
> +            You current profiles which are most likley stored in `/etc/NetworkManager/system-connections` and there is [a tool](https://github.com/janik-haag/nm2nix) to convert them to the needed nix code.
> +            If you add a new adhoc connection via a gui or nmtui or anyting similiar it should just work together with the declarativ ones.
> +            And If you edit a declrativ profile NM will move it to the persitent storage and treat it like a adhoc one,

```suggestion
            And if you edit a declarative profile, NetworkManager will move it to the persistent storage and treat it like a ad-hoc one,
```

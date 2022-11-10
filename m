From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: allow for empty/unmanaged configs
Date: Thu, 10 Nov 2022 17:33:19 +0000
Message-ID: <198691.rc1019430383@nixpkgs.nixlore.dev>
In-Reply-To: <198691.rc1018635282@nixpkgs.nixlore.dev>
References: <198691@nixpkgs.nixlore.dev> <198691.rc1018635282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198691#discussion_r1019430383
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -89,6 +89,9 @@ in
>          On start and if {option}`mutableSettings` is `true`,
>          these options are merged into the configuration file on start, taking
>          precedence over configuration changes made on the web interface.
> +
> +        Set this to `null` (default) for a non-declarative configuration without any
> +        nix-supplied default values.

```suggestion
        Set this to `null` (default) for a non-declarative configuration without any
        Nix-supplied values.
        Declarative configurations are supplied with a default `schema_version`, `bind_host`, and `bind_port`.
```

Looks fine for me, too. The comma in front of the and is common in US English, but not in British English (This is just a note for myself as I had to look that up).

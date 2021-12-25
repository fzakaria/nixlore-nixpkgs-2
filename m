From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: Add settings option
Date: Sat, 25 Dec 2021 01:06:16 +0000
Message-ID: <152029.rc775094433@nixpkgs.nixlore.dev>
In-Reply-To: <152029.patch.24b8c37281cf@nixpkgs.nixlore.dev>
References: <152029@nixpkgs.nixlore.dev> <152029.patch.24b8c37281cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152029#discussion_r775094433
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -44,6 +52,18 @@ in
> [...]
> +      default = { };
> +      description = ''
> +        Configurations for AdGuard Home. On start, these options are merged into
> +        the configuration file, overwriting changes to the same options made
> +        with the web interface.
> +
> +        See https://github.com/AdguardTeam/AdGuardHome/wiki/Configuration#configuration-file for options.
> +      '';

```suggestion
      description = ''
        AdGuard Home configuration. Refer to
        <link xlink:href="https://github.com/AdguardTeam/AdGuardHome/wiki/Configuration#configuration-file"/>
        for details on supported values.
        
        <note><para>
          On start, these options are merged into
          the configuration file, overwriting changes to the same options made
          with the web interface.
        </para></note>
      '';
```
- Users love clickable links :heart:
- It is probably worth making this note standout so users understand exactly what is going to happen ahead of time.

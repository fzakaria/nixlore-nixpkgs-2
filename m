From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: allow for empty/unmanaged configs
Date: Thu, 10 Nov 2022 04:13:36 +0000
Message-ID: <198691.rc1018635282@nixpkgs.nixlore.dev>
In-Reply-To: <198691.patch.7fc36e886cf2@nixpkgs.nixlore.dev>
References: <198691@nixpkgs.nixlore.dev> <198691.patch.7fc36e886cf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198691#discussion_r1018635282
X-GitHub-Login: winterqt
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

Would "values" be more clear, since it wouldn't *just* be default values if other values are added? Not sure, what do you think?

```suggestion
        Set this to `null` (default) for a non-declarative configuration without any
        Nix-supplied values.
```

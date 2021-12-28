From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krill: init at 0.9.4
Date: Tue, 28 Dec 2021 18:37:33 +0000
Message-ID: <152487.rc776029785@nixpkgs.nixlore.dev>
In-Reply-To: <152487.patch.7ef341275ea1@nixpkgs.nixlore.dev>
References: <152487@nixpkgs.nixlore.dev> <152487.patch.7ef341275ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152487#discussion_r776029785
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/krill/default.nix b/pkgs/servers/krill/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    longDescription = ''
> +      Krill is a free, open source RPKI Certificate Authority that lets you run
> +      delegated RPKI under one or multiple Regional Internet Registries (RIRs).
> +      Through its built-in publication server, Krill can publish Route Origin
> +      Authorisations (ROAs) on your own servers or with a third party.
> +    '';
> +    homepage = "https://github.com/NLnetLabs/${pname}";
> +    changelog = "https://github.com/NLnetLabs/${pname}/blob/v${version}/Changelog.md";

```suggestion
    homepage = "https://github.com/NLnetLabs/krill";
    changelog = "https://github.com/NLnetLabs/krill/blob/v${version}/Changelog.md";
```
Substituting the name only makes things harder to read imo, and you can't click the links in github.

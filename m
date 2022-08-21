From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: added patch to support master_preferences
Date: Sun, 21 Aug 2022 01:44:03 +0000
Message-ID: <187300.rc950772964@nixpkgs.nixlore.dev>
In-Reply-To: <187300.patch.6f1aa9b04fba@nixpkgs.nixlore.dev>
References: <187300@nixpkgs.nixlore.dev> <187300.patch.6f1aa9b04fba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187300#discussion_r950772964
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
> @@ -74,6 +74,25 @@ in
> [...]
>        };
> 
> +      initialOpts = mkOption {
> +        type = types.attrs;
> +        description = ''
> +          Default preferences to be set at first startup.
> +          <link xlink:href="https://support.google.com/chrome/a/answer/187948?hl=en">https://support.google.com/chrome/a/answer/187948?hl=en</link>
> +        '';

```suggestion
        description = lib.mdDoc ''
          Default preferences to be set at first startup.
          <https://support.google.com/chrome/a/answer/187948>
        '';
```

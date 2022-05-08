From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] beets: major refactoring
Date: Sun, 08 May 2022 23:12:44 +0000
Message-ID: <172032.rc867553835@nixpkgs.nixlore.dev>
In-Reply-To: <172032.patch.06b03f2e6f46@nixpkgs.nixlore.dev>
References: <172032@nixpkgs.nixlore.dev> <172032.patch.06b03f2e6f46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172032#discussion_r867553835
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -107,6 +107,7 @@ mapAliases ({
>    bazaar = throw "bazaar has been deprecated by breezy"; # Added 2020-04-19
>    bazaarTools = throw "bazaar has been deprecated by breezy"; # Added 2020-04-19
>    bcat = throw "bcat has been removed because upstream is dead"; # Added 2021-08-22
> +  beetsExternalPlugins = throw "beetsExternalPlugins has been deprecated, use beetsPackages.beets-$pluginname"; # Added 2022-05-07

```suggestion
  beetsExternalPlugins = throw "beetsExternalPlugins has been deprecated, use beetsPackages.$pluginname"; # Added 2022-05-07
```

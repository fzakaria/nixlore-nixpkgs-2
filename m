From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add Plasma Mobile Gear 21.05
Date: Sat, 02 Oct 2021 23:21:42 +0000
Message-ID: <125156.rc720741177@nixpkgs.nixlore.dev>
In-Reply-To: <125156.patch.8a2335829c27@nixpkgs.nixlore.dev>
References: <125156@nixpkgs.nixlore.dev> <125156.patch.8a2335829c27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125156#discussion_r720741177
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/plasma-mobile/default.nix b/pkgs/applications/plasma-mobile/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +3. Use `nox-review wip` to check that everything builds.
> +4. Commit the changes and open a pull request.
> +
> +*/
> +
> +{
> +  lib, libsForQt5, fetchurl,
> +}:

```suggestion
{ lib
, libsForQt5
, fetchurl
}:
```

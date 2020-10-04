From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-workspace: add systementry sessionmanagement patch
Date: Sun, 04 Oct 2020 19:07:08 +0000
Message-ID: <99582.rc499278341@nixpkgs.nixlore.dev>
In-Reply-To: <99582.patch.a054b43e8d4b@nixpkgs.nixlore.dev>
References: <99582@nixpkgs.nixlore.dev> <99582.patch.a054b43e8d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99582#discussion_r499278341
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-workspace/default.nix b/pkgs/desktops/plasma-5/plasma-workspace/default.nix
> @@ -46,6 +46,18 @@ mkDerivation {
> [...]
> +     # user session details.
> +     # We're applying this commit from 5.19.90 upgrading the
> +     # systementry applet to use the new sessionmanagement API.
> +     # See https://github.com/NixOS/nixpkgs/issues/98141 for more
> +     # details.
> +     # /!\ Remove this patch for version >= v5.19.90
> +      fetchurl {
> +      name = "003-port-systementry-to-sessionmanagement-api.patch";

```suggestion
      name = "0003-port-systementry-to-sessionmanagement-api.patch";
```

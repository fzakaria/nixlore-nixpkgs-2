From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mepo: 0.4.2 -> 0.5
Date: Sun, 04 Sep 2022 16:21:54 +0000
Message-ID: <189344.rc962338824@nixpkgs.nixlore.dev>
In-Reply-To: <189344.patch.926f3e6429a7@nixpkgs.nixlore.dev>
References: <189344@nixpkgs.nixlore.dev> <189344.patch.926f3e6429a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189344#discussion_r962338824
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mepo/default.nix b/pkgs/applications/misc/mepo/default.nix
> @@ -16,26 +16,53 @@
> [...]
> +
> +# transmits user's location without asking first
> +, geoclueSupport ? false , geoclue2
> +
> +# transmits user's location without asking first
> +, reportLocationToMozilla ? false
> +
> +, gpsdSupport ? true , gpsd

```suggestion
, geoclueSupport ? false, geoclue2

# transmits user's location without asking first
, reportLocationToMozilla ? false

, gpsdSupport ? true, gpsd
```
Shouldn't we assert something here? not sure what tbh

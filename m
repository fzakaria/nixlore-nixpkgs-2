From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxmark3-rrg: Initial commit
Date: Sat, 23 Jan 2021 12:46:46 +0000
Message-ID: <110575.rc563148898@nixpkgs.nixlore.dev>
In-Reply-To: <110575.patch.d935afe65583@nixpkgs.nixlore.dev>
References: <110575@nixpkgs.nixlore.dev> <110575.patch.d935afe65583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110575#discussion_r563148898
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/proxmark3/proxmark3-rrg.nix b/pkgs/tools/security/proxmark3/proxmark3-rrg.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +, hardwarePlatformExtras ? ""
> +
> +, bluetoothSupport ? true
> +
> +, qtSupport ? true }:
> +
> +with lib;

Please use with lib where needed.

```suggestion
```

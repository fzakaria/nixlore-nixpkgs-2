From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pianoteq.{stage-trial,standard-trial,stage-6,stage-7}: init at 7.3.0
Date: Tue, 09 Feb 2021 00:24:41 +0000
Message-ID: <91254.rc572471857@nixpkgs.nixlore.dev>
In-Reply-To: <91254.patch.3fbc8ee27308@nixpkgs.nixlore.dev>
References: <91254@nixpkgs.nixlore.dev> <91254.patch.3fbc8ee27308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91254#discussion_r572471857
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pianoteq/default.nix b/pkgs/applications/audio/pianoteq/default.nix
> @@ -0,0 +1,146 @@
> +{ pkgs ? (import <nixpkgs> {}) }:
> +with pkgs;

```suggestion
{ ... }:
```

please specify the packages explicitly.

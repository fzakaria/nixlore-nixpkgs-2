From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-output-monitor: 1.0.1.0 -> 1.0.1.1
Date: Mon, 22 Feb 2021 01:30:43 +0000
Message-ID: <113927.rc579903231@nixpkgs.nixlore.dev>
In-Reply-To: <113927.patch.1ee875ce6840@nixpkgs.nixlore.dev>
References: <113927@nixpkgs.nixlore.dev> <113927.patch.1ee875ce6840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113927#discussion_r579903231
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nix-output-monitor/default.nix b/pkgs/tools/nix/nix-output-monitor/default.nix
> @@ -4,12 +4,12 @@
>  }:
>  mkDerivation {

```suggestion
mkDerivation rec {
```

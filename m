From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stw: init at unstable-2022-02-04
Date: Tue, 07 Jun 2022 02:11:47 +0000
Message-ID: <176622.rc890704400@nixpkgs.nixlore.dev>
In-Reply-To: <176622.patch.2dcb8491343e@nixpkgs.nixlore.dev>
References: <176622@nixpkgs.nixlore.dev> <176622.patch.2dcb8491343e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176622#discussion_r890704400
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/stw/default.nix b/pkgs/applications/misc/stw/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +, fetchFromGitHub
> +, libX11
> +, fontconfig
> +, libXft
> +, libXrender
> +,
> +}:
> +stdenv.mkDerivation rec {

```suggestion

stdenv.mkDerivation rec {
```

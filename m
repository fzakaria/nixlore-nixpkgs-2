From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [DRAFT] Add 1Password-GUI with BrowserHelper & KeyringHelper-Support
Date: Tue, 20 Jul 2021 07:56:54 +0000
Message-ID: <130652.rc672894265@nixpkgs.nixlore.dev>
In-Reply-To: <130652.patch.4b6bc02005fe@nixpkgs.nixlore.dev>
References: <130652@nixpkgs.nixlore.dev> <130652.patch.4b6bc02005fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130652#discussion_r672894265
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password-gui/default-electron.nix b/pkgs/applications/misc/1password-gui/default-electron.nix
> @@ -0,0 +1,67 @@
> [...]
> +, polkit
> +, xorg
> +}:
> +
> +let
> +  electron = electron_13;
> +in
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation rec {
```

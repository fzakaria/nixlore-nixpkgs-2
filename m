From: "3nprob" <3nprob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vokoscreen-ng: 3.0.8 -> 3.1.0
Date: Sun, 31 Jul 2022 03:53:34 +0000
Message-ID: <165785.rc933921182@nixpkgs.nixlore.dev>
In-Reply-To: <165785.patch.1ad437593c15@nixpkgs.nixlore.dev>
References: <165785@nixpkgs.nixlore.dev> <165785.patch.1ad437593c15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165785#discussion_r933921182
X-GitHub-Login: 3nprob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vokoscreen-ng/default.nix b/pkgs/applications/video/vokoscreen-ng/default.nix
> @@ -40,6 +41,7 @@ mkDerivation rec {
>    buildInputs = [
>      gstreamer
>      libX11
> +    wayland

```suggestion
    pipewire
    wayland
```

From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gktcord4: add nativeBuildInput wrapGappsHook
Date: Sat, 03 Dec 2022 00:47:12 +0000
Message-ID: <204207.rc1038651108@nixpkgs.nixlore.dev>
In-Reply-To: <204207.patch.512aca68d387@nixpkgs.nixlore.dev>
References: <204207@nixpkgs.nixlore.dev> <204207.patch.512aca68d387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204207#discussion_r1038651108
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gtkcord4/default.nix b/pkgs/applications/audio/gtkcord4/default.nix
> @@ -25,6 +26,7 @@ buildGoModule rec {
>    nativeBuildInputs = [
>      gobject-introspection
>      pkg-config
> +    wrapGAppsHook

might fit better here
```suggestion
    wrapGAppsHook4
```

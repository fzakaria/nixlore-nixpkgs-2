From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gns3-server,gns3-gui: 2.2.34 -> 2.2.35.1
Date: Mon, 21 Nov 2022 22:08:25 +0000
Message-ID: <200598.rc1028559079@nixpkgs.nixlore.dev>
In-Reply-To: <200598.patch.e0b64413b053@nixpkgs.nixlore.dev>
References: <200598@nixpkgs.nixlore.dev> <200598.patch.e0b64413b053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200598#discussion_r1028559079
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/gns3/default.nix b/pkgs/applications/networking/gns3/default.nix
> @@ -12,23 +12,18 @@ let
>    extraArgs = rec {
>      mkOverride = attrname: version: sha256:
>        self: super: {
> -        ${attrname} = super.${attrname}.overridePythonAttrs (oldAttrs: {
> +        "${attrname}" = super."${attrname}".overridePythonAttrs (oldAttrs: {

This is a noop

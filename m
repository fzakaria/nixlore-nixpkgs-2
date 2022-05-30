From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: 1.6.0 -> 1.7.1
Date: Mon, 30 May 2022 07:27:49 +0000
Message-ID: <170781.rc884503754@nixpkgs.nixlore.dev>
In-Reply-To: <170781.patch.138a94228d10@nixpkgs.nixlore.dev>
References: <170781@nixpkgs.nixlore.dev> <170781.patch.138a94228d10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170781#discussion_r884503754
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -17,9 +17,13 @@
>  let
>    py = python3.override {
>      packageOverrides = self: super: {
> -      django = super.django_3;

`fetchpatch` can be removed from the inputs

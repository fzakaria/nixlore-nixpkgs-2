From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nginxModules.http=5Fproxy=5Fconnect=5Fmodule=5F?= =?utf-8?q?v{24,25}:_new_modules_for_up_t=E2=80=A6?=
Date: Tue, 26 Sep 2023 21:56:33 +0000
Message-ID: <257336.rc1337822121@nixpkgs.nixlore.dev>
In-Reply-To: <257336.patch.c8a23dd80726@nixpkgs.nixlore.dev>
References: <257336@nixpkgs.nixlore.dev> <257336.patch.c8a23dd80726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257336#discussion_r1337822121
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -311,6 +312,14 @@ let self = {
>      supports = with lib.versions; version: major version == "1" && minor version == "19";

Should we drop the old ones?

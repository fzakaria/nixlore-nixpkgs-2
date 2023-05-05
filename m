From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_treewide:_switch_builtins.fromJSON(builtins.rea?= =?utf-8?q?dFile_./file.json)_to_=E2=80=A6?=
Date: Fri, 05 May 2023 23:26:45 +0000
Message-ID: <230177.rc1186555021@nixpkgs.nixlore.dev>
In-Reply-To: <230177.patch.00000001b4f4@nixpkgs.nixlore.dev>
References: <230177@nixpkgs.nixlore.dev> <230177.patch.00000001b4f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230177#discussion_r1186555021
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/invidious/videojs.nix b/pkgs/servers/invidious/videojs.nix
> @@ -1,7 +1,7 @@
>  { stdenvNoCC, cacert, crystal, openssl, pkg-config, invidious }:

```suggestion
{ lib, stdenvNoCC, cacert, crystal, openssl, pkg-config, invidious }:
```

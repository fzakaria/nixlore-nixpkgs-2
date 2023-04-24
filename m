From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-skk: init at 5.0.15
Date: Mon, 24 Apr 2023 08:36:29 +0000
Message-ID: <223819.rc1174960779@nixpkgs.nixlore.dev>
In-Reply-To: <223819.patch.82247b07934e@nixpkgs.nixlore.dev>
References: <223819@nixpkgs.nixlore.dev> <223819.patch.82247b07934e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223819#discussion_r1174960779
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-skk.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-skk.nix
> @@ -0,0 +1,54 @@
> +{ lib, stdenv

```suggestion
{ lib
, stdenv
```
This is only an artifact of a tree wife change, nothing that should be copied.

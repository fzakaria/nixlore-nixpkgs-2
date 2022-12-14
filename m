From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen goes black with Looking Glass since 22.11 (NVIDIA+GNOME)
Date: Wed, 14 Dec 2022 02:51:02 +0000
Message-ID: <205915.c1350299979@nixpkgs.nixlore.dev>
In-Reply-To: <205915@nixpkgs.nixlore.dev>
References: <205915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205915#issuecomment-1350299979
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Your NixOS version has an [older GNOME Shell version](https://github.com/NixOS/nixpkgs/blob/e8ec26f41fd94805d8fbf2552d8e7a449612c08e/pkgs/desktops/gnome/core/gnome-shell/default.nix#L71). Could you please try with #205135?

Same issue, but this time the error is a little different.

```console
Dec 14 03:48:56 astronaut .gnome-shell-wr[2078]: Failed to post KMS update: drmModeAddFB2 failed (No such file or directory) and drmModeAddFB cannot be used as a fallback because format=0x34325241 (AR24).
Dec 14 03:48:56 astronaut .gnome-shell-wr[2078]: Page flip discarded: drmModeAddFB2 failed (No such file or directory) and drmModeAddFB cannot be used as a fallback because format=0x34325241 (AR24).
Dec 14 03:48:56 astronaut .gnome-shell-wr[2078]: Failed to post KMS update: drmModeAddFB2 failed (No such file or directory) and drmModeAddFB cannot be used as a fallback because format=0x34325241 (AR24).
Dec 14 03:48:56 astronaut .gnome-shell-wr[2078]: Page flip discarded: drmModeAddFB2 failed (No such file or directory) and drmModeAddFB cannot be used as a fallback because format=0x34325241 (AR24).
Dec 14 03:48:56 astronaut .gnome-shell-wr[2078]: Failed to post KMS update: drmModeAddFB2 failed (No such file or directory) and drmModeAddFB cannot be used as a fallback because format=0x34325241 (AR24).
Dec 14 03:48:56 astronaut .gnome-shell-wr[2078]: Page flip discarded: drmModeAddFB2 failed (No such file or directory) and drmModeAddFB cannot be used as a fallback because format=0x34325241 (AR24).
Dec 14 03:48:56 astronaut .gnome-shell-wr[2078]: Failed to post KMS update: drmModeAddFB2 failed (No such file or directory) and drmModeAddFB cannot be used as a fallback because format=0x34325241 (AR24).
Dec 14 03:48:56 astronaut .gnome-shell-wr[2078]: Page flip discarded: drmModeAddFB2 failed (No such file or directory) and drmModeAddFB cannot be used as a fallback because format=0x34325241 (AR24).
Dec 14 03:48:56 astronaut .gnome-shell-wr[2078]: Failed to post KMS update: drmModeAddFB2 failed (No such file or directory) and drmModeAddFB cannot be used as a fallback because format=0x34325241 (AR24).
Dec 14 03:48:56 astronaut .gnome-shell-wr[2078]: Page flip discarded: drmModeAddFB2 failed (No such file or directory) and drmModeAddFB cannot be used as a fallback because format=0x34325241 (AR24).
Dec 14 03:48:56 astronaut .gnome-shell-wr[2078]: Failed to post KMS update: drmModeAddFB2 failed (No such file or directory) and drmModeAddFB cannot be used as a fallback because format=0x34325241 (AR24).
Dec 14 03:48:56 astronaut .gnome-shell-wr[2078]: Page flip discarded: drmModeAddFB2 failed (No such file or directory) and drmModeAddFB cannot be used as a fallback because format=0x34325241 (AR24).
Dec 14 03:48:56 astronaut .gnome-shell-wr[2078]: Failed to post KMS update: drmModeAddFB2 failed (No such file or directory) and drmModeAddFB cannot be used as a fallback because format=0x34325241 (AR24).
Dec 14 03:48:56 astronaut .gnome-shell-wr[2078]: Page flip discarded: drmModeAddFB2 failed (No such file or directory) and drmModeAddFB cannot be used as a fallback because format=0x34325241 (AR24).
Dec 14 03:48:56 astronaut .gnome-shell-wr[2078]: Failed to post KMS update: drmModeAddFB2 failed (No such file or directory) and drmModeAddFB cannot be used as a fallback because format=0x34325241 (AR24).
Dec 14 03:48:56 astronaut .gnome-shell-wr[2078]: Page flip discarded: drmModeAddFB2 failed (No such file or directory) and drmModeAddFB cannot be used as a fallback because format=0x34325241 (AR24).
Dec 14 03:48:56 astronaut .gnome-shell-wr[2078]: Failed to post KMS update: drmModeAddFB2 failed (No such file or directory) and drmModeAddFB cannot be used as a fallback because format=0x34325241 (AR24).
Dec 14 03:48:56 astronaut .gnome-shell-wr[2078]: Page flip discarded: drmModeAddFB2 failed (No such file or directory) and drmModeAddFB cannot be used as a fallback because format=0x34325241 (AR24).
```

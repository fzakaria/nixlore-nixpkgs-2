From: "olafklingt" <olafklingt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-rime: support custom data dir from environment variable for nixos and nix specially
Date: Mon, 25 Apr 2022 14:47:11 +0000
Message-ID: <167032.c1108673081@nixpkgs.nixlore.dev>
In-Reply-To: <167032@nixpkgs.nixlore.dev>
References: <167032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167032#issuecomment-1108673081
X-GitHub-Login: olafklingt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you are right about everything. so after the changes it works for me as well still/again. 
```
services.xserver.desktopManager.runXdgAutostartIfNone = true;
```
didn't solve my issue using sway but there other issues with fcitx and sway so not important.

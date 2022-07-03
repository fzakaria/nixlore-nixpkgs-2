From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frece: init at 1.0.6
Date: Sun, 03 Jul 2022 03:26:52 +0000
Message-ID: <179939.rc912424731@nixpkgs.nixlore.dev>
In-Reply-To: <179939@nixpkgs.nixlore.dev>
References: <179939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179939#discussion_r912424731
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/frece/update.sh b/pkgs/tools/text/frece/update.sh
> @@ -0,0 +1,8 @@
> +#!/usr/bin/env nix-shell

You can also use nix-update to automatically upgrade, without having to write a custom script.

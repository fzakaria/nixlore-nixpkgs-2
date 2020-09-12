From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make socket activated user dbus session mandatory
Date: Sat, 12 Sep 2020 14:26:35 +0000
Message-ID: <97801.rc487414917@nixpkgs.nixlore.dev>
In-Reply-To: <97801.patch.fbc5093649b1@nixpkgs.nixlore.dev>
References: <97801@nixpkgs.nixlore.dev> <97801.patch.fbc5093649b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97801#discussion_r487414917
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/move-systemd-user-units.sh b/pkgs/build-support/setup-hooks/move-systemd-user-units.sh
> @@ -0,0 +1,25 @@
> +#!/run/current-system/sw/bin/bash

Is the shebang here necessary at all? Does it work in a sandboxed build or non-sandboxed build on non-NixOS?

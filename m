From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make socket activated user dbus session mandatory
Date: Sat, 12 Sep 2020 16:32:10 +0000
Message-ID: <97801.rc487425972@nixpkgs.nixlore.dev>
In-Reply-To: <97801.rc487414917@nixpkgs.nixlore.dev>
References: <97801@nixpkgs.nixlore.dev> <97801.rc487414917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97801#discussion_r487425972
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/move-systemd-user-units.sh b/pkgs/build-support/setup-hooks/move-systemd-user-units.sh
> @@ -0,0 +1,25 @@
> +#!/run/current-system/sw/bin/bash

No, the shebang is not serving any function beside helping the editor and shellcheck detect that the code is expected to be Bash compatible.

I changed to a more generic `#!/usr/bin/env bash` line, though, that is probably more familar.

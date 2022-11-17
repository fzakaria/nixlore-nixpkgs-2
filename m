From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 251.8 -> 252.1
Date: Thu, 17 Nov 2022 22:09:51 +0000
Message-ID: <201558.rc1025782989@nixpkgs.nixlore.dev>
In-Reply-To: <201558.rc1024744695@nixpkgs.nixlore.dev>
References: <201558@nixpkgs.nixlore.dev> <201558.rc1024744695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201558#discussion_r1025782989
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -951,7 +951,7 @@ def wait_for_x(self) -> None:
>          def check_x(_: Any) -> bool:
>              cmd = (
>                  "journalctl -b SYSLOG_IDENTIFIER=systemd | "
> -                + 'grep "Reached target Current graphical"'
> +                + 'grep "Reached target graphical-session.target"'

Ah `nixos/lib/test-driver/test_driver/machine.py` matched on the unit description all the time. nvm.

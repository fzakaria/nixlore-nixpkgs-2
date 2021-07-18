From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: normalize the python entrypoint
Date: Sun, 18 Jul 2021 15:13:08 +0000
Message-ID: <125979.rc671857494@nixpkgs.nixlore.dev>
In-Reply-To: <125979.patch.926fb9396881@nixpkgs.nixlore.dev>
References: <125979@nixpkgs.nixlore.dev> <125979.patch.926fb9396881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125979#discussion_r671857494
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -959,6 +945,24 @@ def serial_stdout_off() -> None:
>      log._print_serial_logs = False
>  
>  
> +class EnvDefault(argparse.Action):

for us here right now the existance reason for this new class is clear. but please add a nice comment that explains what this class does, as it will help people who are new to this code.

From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aws-sam-cli: 1.53.0 -> 1.78.0
Date: Thu, 27 Apr 2023 10:12:49 +0000
Message-ID: <224039.rc1178938850@nixpkgs.nixlore.dev>
In-Reply-To: <224039.rc1161418727@nixpkgs.nixlore.dev>
References: <224039@nixpkgs.nixlore.dev> <224039.rc1161418727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224039#discussion_r1178938850
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/aws-sam-cli/default.nix b/pkgs/development/tools/aws-sam-cli/default.nix
> @@ -37,14 +40,6 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> -    # `shutil.get_terminal_size` instead.
> -    # (https://github.com/pallets/click/pull/2130)
> -    ./support-click-8-1.patch
> -    # Werkzeug >= 2.1.0 breaks the `sam local start-lambda` command because
> -    # aws-sam-cli uses a "WERKZEUG_RUN_MAIN" hack to suppress flask output.
> -    # (https://github.com/cs01/gdbgui/issues/425)
> -    ./use_forward_compatible_log_silencing.patch
>    ];

This can not be patched, so I erased it, but I need to check it carefully.

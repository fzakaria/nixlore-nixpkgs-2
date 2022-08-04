From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.omegaconf: Enable more tests
Date: Thu, 04 Aug 2022 06:21:30 +0000
Message-ID: <182823.rc937389705@nixpkgs.nixlore.dev>
In-Reply-To: <182823.rc937190504@nixpkgs.nixlore.dev>
References: <182823@nixpkgs.nixlore.dev> <182823.rc937190504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182823#discussion_r937389705
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydevd/default.nix b/pkgs/development/python-modules/pydevd/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    "test_attach_to_pid_no_threads"
> +    "test_attach_to_pid_halted"
> +    "test_remote_debugger_threads"
> +    "test_path_translation_and_source_reference"
> +    "test_attach_to_pid"
> +    "test_terminate"
> +    "test_gui_event_loop_custom"
> +    # AssertionError: assert '/usr/bin/' == '/usr/bin'

Hm I'm really not sure about this. I created a upstream bug report and added a comment here.

From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emilua: init at 0.4.3
Date: Fri, 01 Sep 2023 19:14:58 +0000
Message-ID: <252781.rc1313418921@nixpkgs.nixlore.dev>
In-Reply-To: <252781.patch.320c62e840c4@nixpkgs.nixlore.dev>
References: <252781@nixpkgs.nixlore.dev> <252781.patch.320c62e840c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252781#discussion_r1313418921
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +    "-Denable_file_io=true"
> +    "-Denable_io_uring=true"
> +    "-Denable_linux_namespaces=true"
> +    "-Denable_tests=true"
> +    "-Denable_manpages=true"
> +  ];
> +
> +  postUnpack = ''mv emilua-http emilua/

Can you please indent that block of code?

Also this is ugly as hell. Read the code below and try to adapt it.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/window-managers/cardboard/default.nix

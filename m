From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update kbd, add tests
Date: Sun, 11 Apr 2021 03:10:04 +0000
Message-ID: <119096.rc611122758@nixpkgs.nixlore.dev>
In-Reply-To: <119096.rc611120371@nixpkgs.nixlore.dev>
References: <119096@nixpkgs.nixlore.dev> <119096.rc611120371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119096#discussion_r611122758
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kbd.nix b/nixos/tests/kbd.nix
> @@ -0,0 +1,20 @@
> [...]
> +    machine.succeed("loadkeys us")
> +    machine.succeed("loadkeys fr")
> +    machine.succeed("loadkeys de")
> +    machine.succeed("loadkeys neo")
> +    machine.succeed("loadkeys bone")
> +    machine.succeed("loadkeys es-olpc")
> +    machine.succeed("loadkeys dvorak")
> +    machine.succeed("loadkeys colemak")

i haven't found that. thanks!

From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] task-keeper: init at 0.12.2
Date: Fri, 01 Nov 2024 17:39:53 +0000
Message-ID: <236516.rc1826113783@nixpkgs.nixlore.dev>
In-Reply-To: <236516.rc1826112890@nixpkgs.nixlore.dev>
References: <236516@nixpkgs.nixlore.dev> <236516.rc1826112890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236516#discussion_r1826113783
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/task-keeper/default.nix b/pkgs/tools/misc/task-keeper/default.nix
> @@ -2,17 +2,17 @@
> [...]
> -    hash = "sha256-oPdg8abAM+uSzx0OhRjDlTf4GdfmT9ALqTaH8u/9PUk=";
> +    rev = "4e39d65d01c44b44ae9876d8a3cb37066ce9f3f7";
> +    hash = "sha256-l/sqYuFrSDJN4Y9NN2fpkEI7AWctezLRi/pNAkPmHRk=";
>    };
>  
>    cargoLock = {
> -    lockFile = "${src}/Cargo.lock";
> +    lockFile = "${./.}/Cargo.lock";

Though I think we can also just wait for the next release now that https://github.com/linux-china/task-keeper/pull/5 is merged.

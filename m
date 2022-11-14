From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limine: init at 4.20230120.0
Date: Mon, 14 Nov 2022 14:07:59 +0000
Message-ID: <194841.rc1021586280@nixpkgs.nixlore.dev>
In-Reply-To: <194841.patch.894d836b7dc1@nixpkgs.nixlore.dev>
References: <194841@nixpkgs.nixlore.dev> <194841.patch.894d836b7dc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194841#discussion_r1021586280
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -0,0 +1,303 @@
> +#!@python3@/bin/python3 -B

I'm going to be taking a look, but it will take a while to go through this.

Would you be opposed to adding typing hints?

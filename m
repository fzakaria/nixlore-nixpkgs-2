From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bcachefs: 2023-06-28 -> 2023-09-22
Date: Sat, 23 Sep 2023 06:28:56 +0000
Message-ID: <256638.rc1334931055@nixpkgs.nixlore.dev>
In-Reply-To: <256638.rc1334926596@nixpkgs.nixlore.dev>
References: <256638@nixpkgs.nixlore.dev> <256638.rc1334926596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256638#discussion_r1334931055
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/update.sh b/pkgs/os-specific/linux/kernel/update.sh
> @@ -12,3 +12,6 @@ COMMIT=1 ./update-libre.sh || echo "update-libre failed with exit code $?"
>  
>  echo "Update linux-hardened"
>  COMMIT=1 ./hardened/update.py || echo "update-hardened failed with exit code $?"
> +
> +echo Update linux-testing-bcacehfs

I just added it because it made my job simpler while writing this patch, I already had one sitting around, I assume bcachefs is coming in v6.7 which is a bit longer time schedule.

We can pull it out in to a `nur-kernels` as @RaitoBezarius suggested in the IRC.

From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bcachefs: 2023-06-28 -> 2023-09-22
Date: Sat, 23 Sep 2023 05:41:59 +0000
Message-ID: <256638.rc1334926596@nixpkgs.nixlore.dev>
In-Reply-To: <256638@nixpkgs.nixlore.dev>
References: <256638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256638#discussion_r1334926596
X-GitHub-Login: Mic92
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

How long do you think we still have this kernel? If the mainline merge goes through this would be just a matter of weeks?

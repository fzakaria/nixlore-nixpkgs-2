From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bcachefs: 2023-06-28 -> 2023-09-22
Date: Mon, 02 Oct 2023 12:27:59 +0000
Message-ID: <256638.rc1342623467@nixpkgs.nixlore.dev>
In-Reply-To: <256638.rc1334926596@nixpkgs.nixlore.dev>
References: <256638@nixpkgs.nixlore.dev> <256638.rc1334926596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256638#discussion_r1342623467
X-GitHub-Login: RaitoBezarius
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

The issue now is that we are dropping 6.4 in #258569, so actually, it would be good to extract the meaningful part to bump to 6.5 and get it ready ASAP even before November.

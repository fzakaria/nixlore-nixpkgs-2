From: "n0emis" <n0emis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zammad: 5.1.1 -> 5.4.1
Date: Fri, 12 May 2023 20:44:59 +0000
Message-ID: <231512.rc1192778905@nixpkgs.nixlore.dev>
In-Reply-To: <231512.rc1192747187@nixpkgs.nixlore.dev>
References: <231512@nixpkgs.nixlore.dev> <231512.rc1192747187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231512#discussion_r1192778905
X-GitHub-Login: n0emis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/misc/zammad/update.sh b/pkgs/applications/networking/misc/zammad/update.sh
> @@ -8,7 +8,8 @@ if [ "$#" -gt 2 ] || [[ "$1" == -* ]]; then
>    exit 1
>  fi
> 
> -VERSION=$(curl -s https://ftp.zammad.com/ | grep -v latest | grep tar.gz | sed "s/<a href=\".*\">zammad-//" | sort -h | tail -n 1 | awk '{print $1}' | sed 's/.tar.gz<\/a>//')
> +#VERSION=$(curl -s https://ftp.zammad.com/ | grep -v latest | grep tar.gz | sed "s/<a href=\".*\">zammad-//" | sort -h | tail -n 1 | awk '{print $1}' | sed 's/.tar.gz<\/a>//')

oops, did'nt mean to commit this :P

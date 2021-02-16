From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Tue, 16 Feb 2021 01:04:16 +0000
Message-ID: <113244.rc576490482@nixpkgs.nixlore.dev>
In-Reply-To: <113244.r590822717@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.r590822717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r576490482
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/update.sh b/pkgs/applications/version-management/sourcehut/update.sh
> @@ -40,8 +40,8 @@ update_version() {
>    git commit -m "$1: $version_old -> $version"
>  }
>  
> -services=( "srht" "buildsrht" "dispatchsrht" "gitsrht" "hgsrht" "hubsrht" "listssrht" "mansrht"
> -           "metasrht" "pastesrht" "todosrht" "scmsrht" )
> +services=( "srht" "buildsrht" "dispatchsrht" "gitsrht" "hgsrht" "hubsrht" "listssrht" "mansrht"

This hunk seems unnecessary.

From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-version: output configurationRevision
Date: Tue, 03 Jan 2023 19:13:38 +0000
Message-ID: <161237.rc1060880458@nixpkgs.nixlore.dev>
In-Reply-To: <161237.rc1055570337@nixpkgs.nixlore.dev>
References: <161237@nixpkgs.nixlore.dev> <161237.rc1055570337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161237#discussion_r1060880458
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-version.sh b/nixos/modules/installer/tools/nixos-version.sh
> @@ -13,6 +13,13 @@ case "$1" in
>      fi
>      echo "@revision@"
>      ;;
> +  --configuration-revision)
> +    if [[ "@configurationRevision@" =~ "@" ]]; then

I also did not particularly like it - I am happy to take a look into `__structuredAttrs` - should this included in this PR?

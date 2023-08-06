From: "akgrant43" <akgrant43@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add GlamorousToolkit package
Date: Sun, 06 Aug 2023 20:40:41 +0000
Message-ID: <240139.rc1285260273@nixpkgs.nixlore.dev>
In-Reply-To: <240139.rc1285130091@nixpkgs.nixlore.dev>
References: <240139@nixpkgs.nixlore.dev> <240139.rc1285130091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240139#discussion_r1285260273
X-GitHub-Login: akgrant43
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/glamoroustoolkit/GlamorousToolkit-GetImage b/pkgs/development/tools/glamoroustoolkit/GlamorousToolkit-GetImage
> @@ -0,0 +1,25 @@
> [...]
> +
> +if [ ! -z "$(ls)" ]
> +then
> +	echo "Warning: the directory is not empty, continuing may overwrite some files"
> +	read -p "Continue? (Y/N): " confirm && [[ $confirm == [yY] || $confirm == [yY][eE][sS] ]] || exit 1
> +fi
> +
> +GTVERSION=$(curl -s https://api.github.com/repos/feenkcom/gtoolkit/releases/latest 2>/dev/null | grep tag_name | cut -d '"' -f 4)

Thanks. :-)

The summary at the bottom of the page (GitHub conversation page) is saying that you are requesting a change here:

![2023-08-06_22-39](https://github.com/NixOS/nixpkgs/assets/2062166/170383a5-b90f-486c-933a-5db10b675144)

However the conversation is showing as resolved, and there's nothing to commit, so I'm not sure what's required.

Thanks again for all your help.

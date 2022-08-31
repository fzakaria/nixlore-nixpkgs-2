From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/*: (maybe) finish description markdown conversion
Date: Wed, 31 Aug 2022 13:32:17 +0000
Message-ID: <188993.rc959591690@nixpkgs.nixlore.dev>
In-Reply-To: <188993.patch.9c3c13b50d02@nixpkgs.nixlore.dev>
References: <188993@nixpkgs.nixlore.dev> <188993.patch.9c3c13b50d02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188993#discussion_r959591690
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/contributing-to-documentation.chapter.md b/doc/contributing/contributing-to-documentation.chapter.md
> @@ -60,6 +60,8 @@ Additional syntax extensions are available, though not all extensions can be use
>    - `` {command}`rm -rfi` `` turns into {command}`rm -rfi`
>    - `` {option}`networking.useDHCP` `` turns into {option}`networking.useDHCP`
>    - `` {file}`/etc/passwd` `` turns into {file}`/etc/passwd`
> +  - `` {var}`/etc/passwd` `` turns into {var}`/etc/passwd`
> +  - `` {env}`/etc/passwd` `` turns into {env}`/etc/passwd`

Should this be something like `` {env}`XDG_DATA_DIRS` ``?

From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings: add toShellVars
Date: Wed, 27 Apr 2022 13:32:40 +0000
Message-ID: <170583.rc859806485@nixpkgs.nixlore.dev>
In-Reply-To: <170583.rc859792271@nixpkgs.nixlore.dev>
References: <170583@nixpkgs.nixlore.dev> <170583.rc859792271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170583#discussion_r859806485
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -324,6 +325,65 @@ rec {
> [...]
> +
> +     Example:
> +       ''
> +         ${toShellVar foo "some string"}
> +         [[ "$foo" == "some string" ]]
> +       ''
> +  */
> +  toShellVar = name: value:

Or `isValidPosixName`, since the reference is https://pubs.opengroup.org/onlinepubs/9699919799/basedefs/V1_chap03.html#tag_03_235

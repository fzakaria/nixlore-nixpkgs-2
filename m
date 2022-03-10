From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tela-circle-icon-theme: 2022-02-08 -> 2022-03-07
Date: Thu, 10 Mar 2022 14:38:36 +0000
Message-ID: <163368.rc823787226@nixpkgs.nixlore.dev>
In-Reply-To: <163368.rc823748143@nixpkgs.nixlore.dev>
References: <163368@nixpkgs.nixlore.dev> <163368.rc823748143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163368#discussion_r823787226
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/tela-circle-icon-theme/default.nix b/pkgs/data/icons/tela-circle-icon-theme/default.nix
> @@ -16,13 +17,13 @@ lib.checkListOfEnum "${pname}: color variants" [ "standard" "black" "blue" "brow
> [...]
> +  version = "2022-03-07";
>  
>    src = fetchFromGitHub {
>      owner = "vinceliuice";
>      repo = pname;
>      rev = version;
> -    sha256 = "08a1jhirvn2x9hhjr0lqqqayhsf446cddapprxpsnsn9q6x2j2gp";
> +    sha256 = "vQeWGZmurvT/UQJ1dx6t+ZeKdJ1Oq9TdHBADw64x18g=";

Fixed by restricting platforms to linux, as darwin systems use case-insensitive filesystems that cause hash mismatches.

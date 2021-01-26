From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] treewide: Fix or comment where fetchFromGitHub fetches a commit which is not on a branch on the specified repo
Date: Tue, 26 Jan 2021 17:09:34 +0000
Message-ID: <110857.rc564681704@nixpkgs.nixlore.dev>
In-Reply-To: <110857.rc564602894@nixpkgs.nixlore.dev>
References: <110857@nixpkgs.nixlore.dev> <110857.rc564602894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110857#discussion_r564681704
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
> @@ -7,6 +7,7 @@ buildLinux (args // {
>    src = fetchFromGitHub {
>      owner = "koverstreet";
>      repo = "bcachefs";
> +    # commit does not exist on any branch on the target repository

Maybe your script is bugged :thinking: ?

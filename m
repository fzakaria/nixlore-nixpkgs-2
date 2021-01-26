From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] treewide: Fix or comment where fetchFromGitHub fetches a commit which is not on a branch on the specified repo
Date: Tue, 26 Jan 2021 15:30:56 +0000
Message-ID: <110857.rc564602894@nixpkgs.nixlore.dev>
In-Reply-To: <110857.patch.a8758fdce5c9@nixpkgs.nixlore.dev>
References: <110857@nixpkgs.nixlore.dev> <110857.patch.a8758fdce5c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110857#discussion_r564602894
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

I found this on `master`: https://github.com/koverstreet/bcachefs/commits/master?after=6a505b63ed3003faf5000f19fd08bbd477d93fbc+139&branch=master

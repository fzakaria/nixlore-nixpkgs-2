From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf: 1.7.0 -> 1.8.0
Date: Tue, 20 Sep 2022 07:29:43 +0000
Message-ID: <191993.rc974983384@nixpkgs.nixlore.dev>
In-Reply-To: <191993.patch.00e586af2da0@nixpkgs.nixlore.dev>
References: <191993@nixpkgs.nixlore.dev> <191993.patch.00e586af2da0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191993#discussion_r974983384
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/buf/default.nix b/pkgs/development/tools/buf/default.nix
> @@ -10,26 +10,22 @@
> [...]
>      # Skip a test that requires networking to be available to work.
>      ./skip_test_requiring_network.patch
>      # Skip TestWorkspaceGit which requires .git and commits.
>      ./skip_test_requiring_dotgit.patch
> -    # Skips the invalid_upstream test as it is flakey. Based on upstream commit
> -    # 27930caf2eb35c2592a77f59ed5afe4d9e2fb7ea.
> -    # This patch may be removed on the next buf update.
> -    ./skip_test_invalid_upstream_flakey.patch

Great that this can be removed! Please remove the patch file from the tree as well

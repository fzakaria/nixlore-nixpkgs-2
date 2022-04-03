From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hut: unstable-2022-03-02 -> 0.1.0
Date: Sun, 03 Apr 2022 15:19:01 +0000
Message-ID: <167035.rc841237529@nixpkgs.nixlore.dev>
In-Reply-To: <167035.patch.994627c44d60@nixpkgs.nixlore.dev>
References: <167035@nixpkgs.nixlore.dev> <167035.patch.994627c44d60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167035#discussion_r841237529
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/hut/default.nix b/pkgs/applications/version-management/git-and-tools/hut/default.nix
> @@ -32,8 +31,6 @@ buildGoModule {
>      make $makeFlags install
>    '';
>  
> -  passthru.updateScript = unstableGitUpdater { };
> -

Will it still be automatically updated without `passthru.updateScript`?

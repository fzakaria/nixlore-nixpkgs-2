From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hut: unstable-2022-03-02 -> 0.1.0
Date: Tue, 05 Apr 2022 12:10:28 +0000
Message-ID: <167035.rc842709783@nixpkgs.nixlore.dev>
In-Reply-To: <167035.rc841237529@nixpkgs.nixlore.dev>
References: <167035@nixpkgs.nixlore.dev> <167035.rc841237529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167035#discussion_r842709783
X-GitHub-Login: SuperSandro2000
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

nix-update can update from github just fine. No need to add extra sugar.

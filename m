From: "skykanin" <skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacevim: init at v1.5.0
Date: Fri, 17 Jul 2020 21:38:04 +0000
Message-ID: <93365.rc456685095@nixpkgs.nixlore.dev>
In-Reply-To: <93365.patch.01f5b9aabaed@nixpkgs.nixlore.dev>
References: <93365@nixpkgs.nixlore.dev> <93365.patch.01f5b9aabaed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93365#discussion_r456685095
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2241,6 +2241,8 @@ in
>  
>    socklog = callPackage ../tools/system/socklog { };
>  
> +  spacevim = callpackage ../applications/editors/spacevim {};

As the bot shows this doesn't build because you made a typo here. It's supposed to be `callPackage` with a capital P and I would also but a space between the curly braces.

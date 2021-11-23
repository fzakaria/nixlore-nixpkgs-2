From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agdaPackages.standard-library: 1.7 -> 1.7.1
Date: Tue, 23 Nov 2021 08:48:18 +0000
Message-ID: <147061.rc754901478@nixpkgs.nixlore.dev>
In-Reply-To: <147061.patch.95d62a696c24@nixpkgs.nixlore.dev>
References: <147061@nixpkgs.nixlore.dev> <147061.patch.95d62a696c24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147061#discussion_r754901478
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/agda-categories/default.nix b/pkgs/development/libraries/agda/agda-categories/default.nix
> @@ -11,6 +11,10 @@ mkDerivation rec {
>      sha256 = "1acb693ad2nrmnn6jxsyrlkc0di3kk2ksj2w9wnyfxrgvfsil7rn";
>    };
>  
> +  postPatch = ''

You could add a comment here referring to this MR telling us to remove this patch again once `agda-categories` is bumped. Then we can merge already now.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ydotool: 0.1.8 -> 2021-01-20
Date: Sat, 03 Apr 2021 00:00:02 +0000
Message-ID: <118364.rc606515701@nixpkgs.nixlore.dev>
In-Reply-To: <118364.patch.584490f6809d@nixpkgs.nixlore.dev>
References: <118364@nixpkgs.nixlore.dev> <118364.patch.584490f6809d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118364#discussion_r606515701
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libuinputplus/default.nix b/pkgs/development/libraries/libuinputplus/default.nix
> @@ -1,14 +1,20 @@
> [...]
>  
>    src  = fetchFromGitHub {
> -    owner  = "YukiWorkshop";
> +    /* I pointed it temporarly to my fork to deal with cmake install directives,
> +    after the PR is merged it should go back to YukiWorkshop.
> +    https://github.com/YukiWorkshop/libuInputPlus/pull/7
> +    */
> +    owner  = "jappeace";

Please fetch a patch instead.

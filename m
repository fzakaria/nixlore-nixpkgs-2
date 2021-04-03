From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ydotool: 0.1.8 -> 2021-01-20
Date: Sat, 03 Apr 2021 00:00:15 +0000
Message-ID: <118364.rc606515855@nixpkgs.nixlore.dev>
In-Reply-To: <118364.patch.c4606d16d4c8@nixpkgs.nixlore.dev>
References: <118364@nixpkgs.nixlore.dev> <118364.patch.c4606d16d4c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118364#discussion_r606515855
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libevdevplus/default.nix b/pkgs/development/libraries/libevdevplus/default.nix
> @@ -2,13 +2,17 @@
> [...]
>    pname = "libevdevplus";
> -  version = "unstable-2019-10-01";
> +  version = "unstable-2021-04-02";
>  
> +    /* I pointed it temporarly to my fork to deal with cmake install directives,
> +    after the PR is merged it should go back to YukiWorkshop.
> +    https://github.com/YukiWorkshop/libevdevPlus/pull/10
> +    */

```suggestion
    # I pointed it temporarly to my fork to deal with cmake install directives,
    # after the PR is merged it should go back to YukiWorkshop.
    # https://github.com/YukiWorkshop/libevdevPlus/pull/10
    #
```

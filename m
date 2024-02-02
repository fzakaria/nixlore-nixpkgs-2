From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSUserEnvBubblewrap: add etcdFiles argument
Date: Fri, 02 Feb 2024 17:59:03 +0000
Message-ID: <174068.rc1476486729@nixpkgs.nixlore.dev>
In-Reply-To: <174068.patch.b0510a50841e@nixpkgs.nixlore.dev>
References: <174068@nixpkgs.nixlore.dev> <174068.patch.b0510a50841e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174068#discussion_r1476486729
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
> @@ -16,6 +16,47 @@ args @ {
>  , unshareUts ? true
>  , unshareCgroup ? true
>  , dieWithParent ? true
> +, etcFiles ? [

This is not really a solution since when people overwrite this argument, they need to repeat all existing entries otherwise things break.

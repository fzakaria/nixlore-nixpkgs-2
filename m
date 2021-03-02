From: "michojel" <michojel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megasync: 4.3.5.0 -> 4.4.0.0
Date: Tue, 02 Mar 2021 17:10:54 +0000
Message-ID: <114776.rc585750849@nixpkgs.nixlore.dev>
In-Reply-To: <114776.rc585698099@nixpkgs.nixlore.dev>
References: <114776@nixpkgs.nixlore.dev> <114776.rc585698099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114776#discussion_r585750849
X-GitHub-Login: michojel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
> @@ -25,16 +25,18 @@
>  , unzip
>  , wget
>  }:
> -
> +let
> +  srcFlavor = "Linux";

I was trying out "Win" flavor and I found it convenient. Nevertheless, using other flavors probably does not make sense as long as "Linux" is available for particular version.
I've just removed this change.

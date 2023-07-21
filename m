From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xssstate: init at 20220924
Date: Fri, 21 Jul 2023 00:03:44 +0000
Message-ID: <244592.rc1270109785@nixpkgs.nixlore.dev>
In-Reply-To: <244592.rc1270097773@nixpkgs.nixlore.dev>
References: <244592@nixpkgs.nixlore.dev> <244592.rc1270097773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244592#discussion_r1270109785
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xssstate/default.nix b/pkgs/tools/X11/xssstate/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  name = "xssstate";
> +  #
> +  # Use the date of the last commit, since there were bug fixes after the 1.1
> +  # release.
> +  #
> +  version = "20220924";
> +  src = fetchgit {
> +    url = "https://git.suckless.org/xssstate/";

Fixed as of e634c0bf6b66030b2238b01878a65a20f28a4e46.

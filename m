From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libint: init at 2.6.0
Date: Fri, 25 Jun 2021 20:11:09 +0000
Message-ID: <128083.rc659011676@nixpkgs.nixlore.dev>
In-Reply-To: <128083.rc658913605@nixpkgs.nixlore.dev>
References: <128083@nixpkgs.nixlore.dev> <128083.rc658913605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128083#discussion_r659011676
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libint/default.nix b/pkgs/development/libraries/libint/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  patches = [
> +    ./fix-paths.patch
> +  ];
> +
> +  nativeBuildInputs = [
> +    autoconf
> +    automake
> +    libtool

`autoreconfHook` does not work here (I tried before submitting the PR).

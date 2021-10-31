From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spidermonkey_*: updates and cleanup
Date: Sun, 31 Oct 2021 23:17:12 +0000
Message-ID: <141056.rc739890667@nixpkgs.nixlore.dev>
In-Reply-To: <141056.rc739779911@nixpkgs.nixlore.dev>
References: <141056@nixpkgs.nixlore.dev> <141056.rc739779911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141056#discussion_r739890667
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/spidermonkey/91.nix b/pkgs/development/interpreters/spidermonkey/91.nix
> @@ -0,0 +1,119 @@
> [...]
> +                   "class JS_PUBLIC_API SharedArrayRawBufferRefs {"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Mozilla's JavaScript engine written in C/C++";
> +    homepage = "https://spidermonkey.dev/";
> +    license = licenses.mpl20;
> +    maintainers = with maintainers; [ ];

sure, my interest in spidermonkey is as a dependency for couchdb which isn't using this version yet, but really should be using it soon.

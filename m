From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spidermonkey_*: updates and cleanup
Date: Sun, 31 Oct 2021 09:05:11 +0000
Message-ID: <141056.rc739779911@nixpkgs.nixlore.dev>
In-Reply-To: <141056.patch.59b832d51a01@nixpkgs.nixlore.dev>
References: <141056@nixpkgs.nixlore.dev> <141056.patch.59b832d51a01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141056#discussion_r739779911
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

please add at least one maintainer for the new version.

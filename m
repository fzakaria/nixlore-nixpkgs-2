From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pypolicyd-spf 2.0.2 -> spf-engine 2.9.3
Date: Mon, 10 Oct 2022 05:53:08 +0000
Message-ID: <195197.rc990929621@nixpkgs.nixlore.dev>
In-Reply-To: <195197.rc990800630@nixpkgs.nixlore.dev>
References: <195197@nixpkgs.nixlore.dev> <195197.rc990800630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195197#discussion_r990929621
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/spf-engine/default.nix b/pkgs/servers/mail/spf-engine/default.nix
> @@ -1,12 +1,12 @@
> [...]
> +  pname = "spf-engine";
> +  majorVersion = builtins.head (builtins.match "([0-9]+\.[0-9]+)\..*" version);
> +  version = "2.9.3";
>  
>    src = fetchurl {
> -    url = "https://launchpad.net/pypolicyd-spf/${majorVersion}/${version}/+download/${pname}-${version}.tar.gz";
> +    url = "https://launchpad.net/${pname}/${majorVersion}/${version}/+download/${pname}-${version}.tar.gz";
>      sha256 = "1nm8y1jjgx6mxrbcxrbdnmkf8vglwp0wiw6jipzh641wb24gi76z";

Nice catch!

From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plausible: 1.4.4 -> 1.5.1
Date: Mon, 21 Aug 2023 06:12:07 +0000
Message-ID: <229201.rc1299651084@nixpkgs.nixlore.dev>
In-Reply-To: <229201.patch.12ccd282a90c@nixpkgs.nixlore.dev>
References: <229201@nixpkgs.nixlore.dev> <229201.patch.12ccd282a90c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229201#discussion_r1299651084
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
> @@ -12,20 +12,20 @@
> [...]
>    };
>  
>    # TODO consider using `mix2nix` as soon as it supports git dependencies.
>    mixFodDeps = beamPackages.fetchMixDeps {
>      pname = "${pname}-deps";
>      inherit src version;
> -    hash = "sha256-ZQfrTxsLzCWFf3vabOk0vyHWZLw69GJovm3vR+7UbMY=";
> +    sha256 = "0psh1477gp7vnj3lka5lgvq4y9c1izx4y18zkhvsa54dbgc07fdc";

`hash` is preferred

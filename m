From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Mon, 31 Oct 2022 18:42:56 +0000
Message-ID: <133537.rc1009747551@nixpkgs.nixlore.dev>
In-Reply-To: <133537.rc996826997@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev> <133537.rc996826997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#discussion_r1009747551
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/foomatic-db-ppds/default.nix b/pkgs/misc/cups/drivers/foomatic-db-ppds/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +let
> +  foomatic-db-packages = [ foomatic-db foomatic-db-nonfree ];
> +
> +  foomatic-db-combined = buildEnv {
> +    name = "foomatic-db-combined";
> +    paths = foomatic-db-packages;
> +    pathsToLink = [ "/share/foomatic" ];
> +    postBuild = ''

Yes, I appended a corresponding comment.

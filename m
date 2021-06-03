From: "haskie-lambda" <haskie-lambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Adding TypeDB
Date: Thu, 03 Jun 2021 11:36:57 +0000
Message-ID: <125350.rc644718190@nixpkgs.nixlore.dev>
In-Reply-To: <125350.rc644557196@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev> <125350.rc644557196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350#discussion_r644718190
X-GitHub-Login: haskie-lambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/typedb/default.nix b/pkgs/servers/typedb/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +      res=`$out/typedb client`
> +      echo "--"
> +      echo $res
> +      '';
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "TypeDB is a distributed knowledge graph: a logical database to organise large and complex networks of data as one body of knowledge.";

rewrote it to try to make if conforming

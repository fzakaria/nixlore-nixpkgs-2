From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neo4j: resolve compgen dependency error
Date: Sat, 14 Aug 2021 23:00:13 +0000
Message-ID: <130857.rc689001722@nixpkgs.nixlore.dev>
In-Reply-To: <130857.patch.13522b74b200@nixpkgs.nixlore.dev>
References: <130857@nixpkgs.nixlore.dev> <130857.patch.13522b74b200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130857#discussion_r689001722
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/neo4j/default.nix b/pkgs/servers/nosql/neo4j/default.nix
> @@ -1,36 +1,47 @@
> [...]
>    src = fetchurl {
>      url = "https://neo4j.com/artifact.php?name=neo4j-community-${version}-unix.tar.gz";
> -    sha256 = "1zjb6cgk2lpzx6pq1cs5fh65in6b5ccpl1cgfiglgpjc948mnhzv";
> +    sha256 = "3474f3ec9da57fb627af71652ae6ecbd036e6ea689379f09e77e4cd8ba4b5515";
>    };
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  nativeBuildInputs = [ makeWrapper bashInteractive ];

~~Why does this need to be the interactive bash?~~

We don't need this here.

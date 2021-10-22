From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hadoop: package rewrite and module improvements
Date: Fri, 22 Oct 2021 11:27:42 +0000
Message-ID: <141143.rc734457555@nixpkgs.nixlore.dev>
In-Reply-To: <141143.patch.bf845918d2be@nixpkgs.nixlore.dev>
References: <141143@nixpkgs.nixlore.dev> <141143.patch.bf845918d2be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141143#discussion_r734457555
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
> @@ -1,180 +1,95 @@
> [...]
>    };
> -  hadoop_3_1 = common {
> -    version = "3.1.1";
> -    sha256 = "04hhdbyd4x1hy0fpy537f8mi0864hww97zap29x7dk1smrffwabd";
> -    dependencies-sha256 = "1q63jsxg3d31x0p8hvhpvbly2b07almyzsbhwphbczl3fhlqgiwn";
> -    tomcat = null;
> -    maven = maven-jdk8;
> +  hadoop_2_10 = common rec {

```suggestion
  hadoop_2 = common rec {
```

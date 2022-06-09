From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cassandra-cpp-driver: init at 2.16.2
Date: Thu, 09 Jun 2022 20:15:56 +0000
Message-ID: <176535.rc893916693@nixpkgs.nixlore.dev>
In-Reply-To: <176535.patch.8b41b993e033@nixpkgs.nixlore.dev>
References: <176535@nixpkgs.nixlore.dev> <176535.patch.8b41b993e033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176535#discussion_r893916693
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21612,6 +21612,8 @@ with pkgs;
>    };
>    cassandra = cassandra_3_11;
>  
> +  cassandra-cpp-driver = callPackage ../development/libraries/cassandra-cpp-driver/default.nix { };

```suggestion
   cassandra-cpp-driver = callPackage ../development/libraries/cassandra-cpp-driver { };
```

From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pgaudit: init at 1.7.0
Date: Fri, 20 Jan 2023 14:12:08 +0000
Message-ID: <208250.rc1082589324@nixpkgs.nixlore.dev>
In-Reply-To: <208250.patch.1aaf43022fc0@nixpkgs.nixlore.dev>
References: <208250@nixpkgs.nixlore.dev> <208250.patch.1aaf43022fc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208250#discussion_r1082589324
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgaudit.nix b/pkgs/servers/sql/postgresql/ext/pgaudit.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "pgaudit";
> +    repo = "pgaudit";
> +    rev = version;
> +    sha256 = "sha256-5z2F5huydSX9kSEFGTXyAw0x9mHM9+4bFqMn4jS+sG4=";
> +  };
> +
> +  buildInputs = [ kerberos openssl postgresql ];

```suggestion
  buildInputs = [ libkrb5 openssl postgresql ];
```
same here

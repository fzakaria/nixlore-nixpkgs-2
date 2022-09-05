From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrseas: 0.8.0 -> 0.9.1
Date: Mon, 05 Sep 2022 08:04:58 +0000
Message-ID: <169866.rc962606164@nixpkgs.nixlore.dev>
In-Reply-To: <169866.patch.2c6f925ea9a1@nixpkgs.nixlore.dev>
References: <169866@nixpkgs.nixlore.dev> <169866.patch.2c6f925ea9a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169866#discussion_r962606164
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/pyrseas/default.nix b/pkgs/development/tools/database/pyrseas/default.nix
> @@ -1,39 +1,39 @@
> [...]
>        repo = "pgdbconn";
>        rev = "v${version}";
> -      sha256 = "09r4idk5kmqi3yig7ip61r6js8blnmac5n4q32cdcbp1rcwzdn6z";
> +      hash = "sha256-39j2OcvhLtaYGJjYwlS1dCEtTQ7mxvOiHxHXWWaLJCc=";
>      };
>      # The tests are impure (they try to access a PostgreSQL server)
>      doCheck = false;
>      propagatedBuildInputs = [

```suggestion
    propagatedBuildInputs = with python3Packages; [
```

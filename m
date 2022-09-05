From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrseas: 0.8.0 -> 0.9.1
Date: Mon, 05 Sep 2022 08:05:13 +0000
Message-ID: <169866.rc962606360@nixpkgs.nixlore.dev>
In-Reply-To: <169866.patch.2c6f925ea9a1@nixpkgs.nixlore.dev>
References: <169866@nixpkgs.nixlore.dev> <169866.patch.2c6f925ea9a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169866#discussion_r962606360
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/pyrseas/default.nix b/pkgs/development/tools/database/pyrseas/default.nix
> @@ -1,39 +1,39 @@
> [...]
> -    rev = "2e9be763e61168cf20d28bd69010dc5875bd7b97";
> -    sha256 = "1h9vahplqh0rzqjsdq64qqar6hj1bpbc6nl1pqwwgca56385br8r";
> +    rev = version;
> +    hash = "sha256-+MxnxvbLMxK1Ak+qKpKe3GHbzzC+XHO0eR7rl4ON9H4=";
>    };
>    # The tests are impure (they try to access a PostgreSQL server)
>    doCheck = false;
>    propagatedBuildInputs = [

```suggestion
  propagatedBuildInputs = with python3Packages; [
```

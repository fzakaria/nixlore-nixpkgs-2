From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitoxide: init at 0.3.0
Date: Sat, 15 Aug 2020 00:38:09 +0000
Message-ID: <95418.rc470915492@nixpkgs.nixlore.dev>
In-Reply-To: <95418.patch.a2df21006f2c@nixpkgs.nixlore.dev>
References: <95418@nixpkgs.nixlore.dev> <95418.patch.a2df21006f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95418#discussion_r470915492
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitoxide/default.nix b/pkgs/applications/version-management/gitoxide/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Byron";
> +    repo = "gitoxide";
> +    rev = "v${version}";
> +    sha256 = "0xpic9jx7nrxi5d8lqch2vxpvipx994d717c4n0kgr3ipyij1347";
> +  };
> +
> +  verifyCargoDeps = true;

`verifyCargoDeps` was removed from `buildRustPackage`.
```suggestion
```

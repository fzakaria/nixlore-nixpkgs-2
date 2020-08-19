From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashfocus: init at 2.2.2 & pythonPackages.xpybutil: init at 0.0.6
Date: Wed, 19 Aug 2020 18:40:35 +0000
Message-ID: <95757.rc473243721@nixpkgs.nixlore.dev>
In-Reply-To: <95757.patch.0e4adef9bdb8@nixpkgs.nixlore.dev>
References: <95757@nixpkgs.nixlore.dev> <95757.patch.0e4adef9bdb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95757#discussion_r473243721
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xpybutil/default.nix b/pkgs/development/python-modules/xpybutil/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  pname = "xpybutil";
> +  version = "0.0.6";
> +
> +  # Pypi only offers a wheel
> +  src = fetchFromGitHub {
> +    owner = "BurntSushi";
> +    repo = "${pname}";
> +    rev = "${version}";

```suggestion
    repo = pname;
    rev = version;
```

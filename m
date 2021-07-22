From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.leb128: init at 1.0.4
Date: Thu, 22 Jul 2021 10:08:44 +0000
Message-ID: <131012.rc674665715@nixpkgs.nixlore.dev>
In-Reply-To: <131012.patch.31461fd4c588@nixpkgs.nixlore.dev>
References: <131012@nixpkgs.nixlore.dev> <131012.patch.31461fd4c588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131012#discussion_r674665715
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/leb128/default.nix b/pkgs/development/python-modules/leb128/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "1.0.4";
> +
> +  # fetchPypi doesn't include files required for tests
> +  src = fetchFromGitHub {
> +    owner = "mohanson";
> +    repo = "leb128";
> +    # repo lacks proper version tags
> +    rev = "bffcb77";

```suggestion
    rev = "bffcb77f71501c2972d1961c9559e47e7107d838";
```

https://github.com/mohanson/leb128/issues/5

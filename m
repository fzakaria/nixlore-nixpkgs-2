From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mox: remove
Date: Wed, 22 Feb 2023 03:18:56 +0000
Message-ID: <217544.rc1113785177@nixpkgs.nixlore.dev>
In-Reply-To: <217544.patch.0cbae1a9f1e9@nixpkgs.nixlore.dev>
References: <217544@nixpkgs.nixlore.dev> <217544.patch.0cbae1a9f1e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217544#discussion_r1113785177
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -130,6 +130,7 @@ mapAliases ({
>    mailman-web = throw "Please use pkgs.mailman-web"; # added 2022-04-29
>    mistune_0_8 = throw "mistune_0_8 was removed because it was outdated and insecure"; # added 2022-08-12
>    mistune_2_0 = mistune; # added 2022-08-12
> +  mox = throw "mox is unmaintained"; # added 2023-02-21

```suggestion
  mox = throw "mox was removed because it is unmaintained"; # added 2023-02-21
```

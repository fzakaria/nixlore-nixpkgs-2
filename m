From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.aiojobs: init at 0.2.2
Date: Mon, 17 Aug 2020 10:23:06 +0000
Message-ID: <95419.rc471384165@nixpkgs.nixlore.dev>
In-Reply-To: <95419.rc470828278@nixpkgs.nixlore.dev>
References: <95419@nixpkgs.nixlore.dev> <95419.rc470828278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95419#discussion_r471384165
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiojobs/default.nix b/pkgs/development/python-modules/aiojobs/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, pygments
> +, lib
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "aiojobs";
> +  version = "0.2.2";
> +  format = "flit";

```suggestion
  format = "flit";
  disabled = isPy27;
```

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.aiojobs: init at 0.2.2
Date: Mon, 17 Aug 2020 19:37:09 +0000
Message-ID: <95419.rc471731968@nixpkgs.nixlore.dev>
In-Reply-To: <95419.patch.f0f6c6eb3c8b@nixpkgs.nixlore.dev>
References: <95419@nixpkgs.nixlore.dev> <95419.patch.f0f6c6eb3c8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95419#discussion_r471731968
X-GitHub-Login: jonringer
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

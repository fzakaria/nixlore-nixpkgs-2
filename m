From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.aiojobs: init at 0.2.2
Date: Mon, 17 Aug 2020 19:36:59 +0000
Message-ID: <95419.rc471731889@nixpkgs.nixlore.dev>
In-Reply-To: <95419.patch.f0f6c6eb3c8b@nixpkgs.nixlore.dev>
References: <95419@nixpkgs.nixlore.dev> <95419.patch.f0f6c6eb3c8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95419#discussion_r471731889
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiojobs/default.nix b/pkgs/development/python-modules/aiojobs/default.nix
> @@ -0,0 +1,43 @@
> +{ buildPythonPackage
> +, fetchPypi

```suggestion
, fetchPypi
, isPy27
```

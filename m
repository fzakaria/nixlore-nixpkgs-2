From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update friture to master branch, add necessary python packages
Date: Thu, 03 Sep 2020 19:42:17 +0000
Message-ID: <93543.rc483212980@nixpkgs.nixlore.dev>
In-Reply-To: <93543.patch.0bd7760b9b2b@nixpkgs.nixlore.dev>
References: <93543@nixpkgs.nixlore.dev> <93543.patch.0bd7760b9b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93543#discussion_r483212980
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rtmixer/default.nix b/pkgs/development/python-modules/rtmixer/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +, pa-ringbuffer
> +, sounddevice
> +, lib
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "rtmixer";
> +  version = "0.1.1";

```suggestion
  version = "0.1.1";
  disabled = isPy27;
```

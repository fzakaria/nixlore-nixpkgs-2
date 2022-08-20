From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mne-python: 1.0.3 -> 1.1.0
Date: Sat, 20 Aug 2022 11:34:44 +0000
Message-ID: <187587.rc950685581@nixpkgs.nixlore.dev>
In-Reply-To: <187587.patch.5e9296c30ac0@nixpkgs.nixlore.dev>
References: <187587@nixpkgs.nixlore.dev> <187587.patch.5e9296c30ac0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187587#discussion_r950685581
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mne-python/default.nix b/pkgs/development/python-modules/mne-python/default.nix
> @@ -1,53 +1,62 @@
> [...]
> +, tqdm
>  }:
>  
>  buildPythonPackage rec {
>    pname = "mne-python";
> -  version = "1.0.3";
> -
> -  disabled = isPy27;

This should be updated as upstream is limiting the their support to [>=3.7](https://github.com/mne-tools/mne-python/blob/main/setup.py#L101).

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra-check: 1.2.0 -> 1.3.4
Date: Sun, 24 Apr 2022 22:17:54 +0000
Message-ID: <169799.rc857185616@nixpkgs.nixlore.dev>
In-Reply-To: <169799.rc857049971@nixpkgs.nixlore.dev>
References: <169799@nixpkgs.nixlore.dev> <169799.rc857049971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169799#discussion_r857185616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hydra-check/default.nix b/pkgs/development/python-modules/hydra-check/default.nix
> @@ -2,46 +2,39 @@
> [...]
> -    sha256 = "EegoQ8qTrFGFYbCDsbAOE4Afg9haLjYdC0Cux/yvSk8=";
> +    rev = "v${version}";
> +    sha256 = "sha256-voSbpOPJUPjwzdMLVt2TC/FIi6LKk01PLd/GczOAUR8=";
>    };
>  
> +  nativeBuildInputs = [ poetry-core ];
>    propagatedBuildInputs = [
> -    docopt

```
       last 10 log lines:
       > Finished executing pipBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./hydra_check-1.2.0-py2.py3-none-any.whl
       > Requirement already satisfied: requests in /nix/store/vc3ckbxix6hpyzmvlpkzkjs7w5k39hq4-python3.10-requests-2.27.1/lib/python3.10/site-packages (from hydra-check==1.2.0) (2.27.1)
       > Requirement already satisfied: beautifulsoup4 in /nix/store/kwrym5sg605kn7kfk5nd1qhkh4slv3jq-python3.10-beautifulsoup4-4.10.0/lib/python3.10/site-packages (from hydra-check==1.2.0) (4.10.0)
       > ERROR: Could not find a version that satisfies the requirement docopt (from hydra-check) (from versions: none)
       > ERROR: No matching distribution found for docopt
       >
       For full logs, run 'nix log /nix/store/6g8lgjpch17mm8h10p4jsrsmraidwfl4-python3.10-hydra-check-1.3.4.drv'.
```

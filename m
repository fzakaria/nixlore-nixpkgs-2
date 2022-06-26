From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.urllib3: remove pyopenssl as it is no longer recommended
Date: Sun, 26 Jun 2022 14:27:24 +0000
Message-ID: <179159.rc906826976@nixpkgs.nixlore.dev>
In-Reply-To: <179159.patch.fb7630915784@nixpkgs.nixlore.dev>
References: <179159@nixpkgs.nixlore.dev> <179159.patch.fb7630915784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179159#discussion_r906826976
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/urllib3/default.nix b/pkgs/development/python-modules/urllib3/default.nix
> @@ -29,8 +32,9 @@ buildPythonPackage rec {
>    };
>  
>    # FIXME: remove backwards compatbility hack

```suggestion
```
We should rather make both optional-dependencies opt-in. Since this will probably cause a massive fallout on linux this needs to go to staging or much preferable python-updates. But we currently don't have any python-updates run running, so this presumable needs to wait a little bit.

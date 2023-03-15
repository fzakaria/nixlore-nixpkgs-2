From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.nianet: init at 1.1.4
Date: Wed, 15 Mar 2023 14:05:29 +0000
Message-ID: <206400.rc1137134126@nixpkgs.nixlore.dev>
In-Reply-To: <206400.patch.149cbebf93cb@nixpkgs.nixlore.dev>
References: <206400@nixpkgs.nixlore.dev> <206400.patch.149cbebf93cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206400#discussion_r1137134126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nianet/default.nix b/pkgs/development/python-modules/nianet/default.nix
> @@ -8,24 +8,26 @@
> [...]
>    disabled = pythonOlder "3.6";
>  
>    src = fetchFromGitHub {
>      owner = "SasoPavlic";
>      repo = pname;
> -    rev = "Latest";
> -    sha256 = "sha256-df3kOWs17fT74dyKF2ZqPNOhMeH8yDEDkJOsMtFNHsM=";
> +    rev = "version_1.1.4";

```suggestion
    rev = "version_${version}";
```

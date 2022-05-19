From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.deal: init at 4.23.3
Date: Thu, 19 May 2022 17:04:47 +0000
Message-ID: <173141.rc877309439@nixpkgs.nixlore.dev>
In-Reply-To: <173141.patch.e763e37b49ab@nixpkgs.nixlore.dev>
References: <173141@nixpkgs.nixlore.dev> <173141.patch.e763e37b49ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173141#discussion_r877309439
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deal-solver/default.nix b/pkgs/development/python-modules/deal-solver/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  version = "0.1.0";
> +  format = "pyproject";
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "life4";
> +    repo = pname;
> +    rev = "refs/tags/${version}";

```suggestion
    rev = version;
```

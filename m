From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytest-md-report: init at 0.3.0
Date: Thu, 02 Mar 2023 08:14:32 +0000
Message-ID: <218706.rc1122731162@nixpkgs.nixlore.dev>
In-Reply-To: <218706.patch.ec71e78501a3@nixpkgs.nixlore.dev>
References: <218706@nixpkgs.nixlore.dev> <218706.patch.ec71e78501a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218706#discussion_r1122731162
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-md-report/default.nix b/pkgs/development/python-modules/pytest-md-report/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  version = "0.3.0";
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchPypi {
> +    pname = "pytest-md-report";
> +    inherit version;

```suggestion
    inherit pname version;
```

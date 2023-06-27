From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] new python population genetics modules
Date: Tue, 27 Jun 2023 21:08:05 +0000
Message-ID: <240183.rc1244361367@nixpkgs.nixlore.dev>
In-Reply-To: <240183.patch.70eb0c17bedb@nixpkgs.nixlore.dev>
References: <240183@nixpkgs.nixlore.dev> <240183.patch.70eb0c17bedb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240183#discussion_r1244361367
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/demes/default.nix b/pkgs/development/python-modules/demes/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pname = "demes";
> +  version = "0.2.3";
> +  format = "pyproject";
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "9e613b65b475dba277bca751de1f37a89fd5eb4d856ba27733a2099c8a823617";

```suggestion
    hash = "9e613b65b475dba277bca751de1f37a89fd5eb4d856ba27733a2099c8a823617";
```
Has the same effect but is nicer to read since it's obvious that its sha256.

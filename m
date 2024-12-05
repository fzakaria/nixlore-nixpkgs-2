From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.consul2: init at 0.1.5
Date: Thu, 05 Dec 2024 19:18:57 +0000
Message-ID: <191068.rc1871957263@nixpkgs.nixlore.dev>
In-Reply-To: <191068.patch.96480216ec4c@nixpkgs.nixlore.dev>
References: <191068@nixpkgs.nixlore.dev> <191068.patch.96480216ec4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191068#discussion_r1871957263
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/consul2/default.nix b/pkgs/development/python-modules/consul2/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  fetchPypi,
> +  requests,
> +  six,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "python-consul2";
> +  version = "0.1.5";

```suggestion
  version = "0.1.5";
  pyproject = true;
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] OpenStack: init several clients
Date: Wed, 15 Sep 2021 12:47:33 +0000
Message-ID: <137838.rc709150468@nixpkgs.nixlore.dev>
In-Reply-To: <137838.patch.7e13a25c8e23@nixpkgs.nixlore.dev>
References: <137838@nixpkgs.nixlore.dev> <137838.patch.7e13a25c8e23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137838#discussion_r709150468
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tempest/default.nix b/pkgs/development/python-modules/tempest/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "24fcc0baa2044454b17b6b4aa2b1b19682cf95eb92ca38a2f289d3cbc488b170";
> +  };
> +
> +  nativeBuildInputs = [
> +    pbr

Goes into propagated

```
result/lib/python3.9/site-packages/tempest/cmd/main.py
19:from pbr import version
```

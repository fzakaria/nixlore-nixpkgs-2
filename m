From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: create new package
Date: Mon, 25 Apr 2022 23:42:15 +0000
Message-ID: <167249.rc858105763@nixpkgs.nixlore.dev>
In-Reply-To: <167249.patch.1a6070c96849@nixpkgs.nixlore.dev>
References: <167249@nixpkgs.nixlore.dev> <167249.patch.1a6070c96849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167249#discussion_r858105763
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/whoogle-search/default.nix b/pkgs/applications/networking/whoogle-search/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  version = "0.7.1";
> +
> +  src = python3.pkgs.fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-jn5Plm0yps3yww9Uj3Z77HejuAEMhw1/MqJpCcn7Vv8=";
> +  };
> +
> +  patchPhase = ''

```suggestion
  postPatch = ''
```

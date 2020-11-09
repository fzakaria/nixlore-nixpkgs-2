From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.kaggle: 1.5.6 -> 1.5.9
Date: Mon, 09 Nov 2020 15:13:03 +0000
Message-ID: <103204.rc519887265@nixpkgs.nixlore.dev>
In-Reply-To: <103204.patch.90b095a407fa@nixpkgs.nixlore.dev>
References: <103204@nixpkgs.nixlore.dev> <103204.patch.90b095a407fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103204#discussion_r519887265
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kaggle/default.nix b/pkgs/development/python-modules/kaggle/default.nix
> @@ -5,18 +5,20 @@
> [...]
>    pname = "kaggle";
> -  version = "1.5.6";
> +  version = "1.5.9";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "0f5qrkgklcpgbwncrif7aw4f86dychqplh7k3f4rljwnr9yhjb1w";
> +    # sha256 = "0f5qrkgklcpgbwncrif7aw4f86dychqplh7k3f4rljwnr9yhjb1w";

```suggestion
```

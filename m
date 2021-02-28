From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sacad: init at 2.3.4
Date: Sun, 28 Feb 2021 16:36:16 +0000
Message-ID: <114618.rc584322834@nixpkgs.nixlore.dev>
In-Reply-To: <114618.patch.38ea3741bc5f@nixpkgs.nixlore.dev>
References: <114618@nixpkgs.nixlore.dev> <114618.patch.38ea3741bc5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114618#discussion_r584322834
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/web-cache/default.nix b/pkgs/development/python-modules/web-cache/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "web_cache";
> +    sha256 = "1d8f1s3i0s3h1jqvjq6cp639hhbbpxvyq7cf9dwzrvvvr0s0m8fm";
> +  };
> +
> +  # No tests in downloaded archive
> +  doCheck = false;

```suggestion
  doCheck = false;
  
  pythonImportsCheck = [ "web_cache" ];
```

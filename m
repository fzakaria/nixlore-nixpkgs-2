From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] awscli: 1.19.52 -> 1.19.55
Date: Thu, 22 Apr 2021 00:45:47 +0000
Message-ID: <120066.rc617986148@nixpkgs.nixlore.dev>
In-Reply-To: <120066.patch.3e4713e16b56@nixpkgs.nixlore.dev>
References: <120066@nixpkgs.nixlore.dev> <120066.patch.3e4713e16b56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120066#discussion_r617986148
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/s3transfer/default.nix b/pkgs/development/python-modules/s3transfer/default.nix
> @@ -14,15 +14,16 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "7fdddb4f22275cf1d32129e21f056337fd2a80b6ccef1664528145b72c49e6d2";
> +    sha256 = "sha256-89/XkcrSeZQD48gFGBCnym7h0uYw5dKo+WSdiSvbPbY=";
>    };
>  
>    propagatedBuildInputs =

```suggestion
  propagatedBuildInputs = [
```

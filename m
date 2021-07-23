From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Prompt toolkit
Date: Fri, 23 Jul 2021 14:34:34 +0000
Message-ID: <131096.rc675613002@nixpkgs.nixlore.dev>
In-Reply-To: <131096.patch.d455fa6f3c95@nixpkgs.nixlore.dev>
References: <131096@nixpkgs.nixlore.dev> <131096.patch.d455fa6f3c95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131096#discussion_r675613002
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/softlayer/default.nix b/pkgs/development/python-modules/softlayer/default.nix
> @@ -20,9 +20,9 @@ buildPythonPackage rec {
>    version = "5.8.4";
>    disabled = isPy27;
>  
> -  propagatedBuildInputs = [ ptable click requests prompt_toolkit pygments urllib3 ];
> +  propagatedBuildInputs = [ ptable click requests prompt-toolkit pygments urllib3 ];
>  
> -  checkInputs = [ pytest pytest-cov mock sphinx testtools ptable click requests prompt_toolkit pygments urllib3 ];
> +  checkInputs = [ pytest pytest-cov mock sphinx testtools ptable click requests prompt-toolkit pygments urllib3 ];

```suggestion
  checkInputs = [ pytest pytest-cov mock sphinx testtools ];
```

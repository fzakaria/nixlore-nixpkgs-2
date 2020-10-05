From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [No Merge] pythonPackages.*: bump minor versions
Date: Mon, 05 Oct 2020 22:56:22 +0000
Message-ID: <99636.rc499915713@nixpkgs.nixlore.dev>
In-Reply-To: <99636.rc499914204@nixpkgs.nixlore.dev>
References: <99636@nixpkgs.nixlore.dev> <99636.rc499914204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99636#discussion_r499915713
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-mgmt-commerce/default.nix b/pkgs/development/python-modules/azure-mgmt-commerce/default.nix
> @@ -10,13 +10,13 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "Azure";
>      repo = "azure-sdk-for-python";
> -    rev = "ee5b47525d6c1eae3b1fd5f65b0421eab62a6e6f";
> -    sha256 = "0xzdn7da5c3q5knh033vbsqk36vwbm75cx8vf10x0yj58krb4kn4";
> +    rev = "azure-core_${version}";
> +    sha256 = "1nx0mwkvwy34dpmkp3gbbjxvz12cnj2xr8lrxg1hq9clqkrl9yl5";
>    };

easiest solution I could think of would be to blacklist the repo. Or instead of making a "one-off" exception, just convert these to using `fetchPypi`

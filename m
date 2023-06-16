From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] enochecker-test: init at 0.9.0
Date: Fri, 16 Jun 2023 08:14:11 +0000
Message-ID: <237770.rc1231934832@nixpkgs.nixlore.dev>
In-Reply-To: <237770.patch.70ef85e77867@nixpkgs.nixlore.dev>
References: <237770@nixpkgs.nixlore.dev> <237770.patch.70ef85e77867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237770#discussion_r1231934832
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3242,6 +3242,8 @@ self: super: with self; {
>  
>    enocean = callPackage ../development/python-modules/enocean { };
>  
> +  enochecker_core = callPackage ../development/python-modules/enochecker_core { };

```suggestion
  enochecker-core = callPackage ../development/python-modules/enochecker-core { };
```

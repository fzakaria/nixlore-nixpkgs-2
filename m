From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hindsight: init at 2021.01.16
Date: Sun, 24 Jan 2021 03:33:10 +0000
Message-ID: <110620.rc563231455@nixpkgs.nixlore.dev>
In-Reply-To: <110620.patch.13526d8d58cb@nixpkgs.nixlore.dev>
References: <110620@nixpkgs.nixlore.dev> <110620.patch.13526d8d58cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110620#discussion_r563231455
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12174,6 +12174,10 @@ in
>  
>    ccloud-cli = callPackage ../development/tools/ccloud-cli { };
>  
> +  hindsight = callPackage ../development/tools/hindsight {
> +    pythonPackages = python3Packages;
> +  };

```suggestion
  hindsight = callPackage ../development/tools/hindsight { };
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotenv-linter: init at 3.0.0
Date: Tue, 02 Feb 2021 22:44:14 +0000
Message-ID: <111685.rc568982997@nixpkgs.nixlore.dev>
In-Reply-To: <111685.patch.61947bee3fde@nixpkgs.nixlore.dev>
References: <111685@nixpkgs.nixlore.dev> <111685.patch.61947bee3fde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111685#discussion_r568982997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2126,6 +2126,8 @@ in
>  
>    dosage = callPackage ../applications/graphics/dosage { };
>  
> +  dotenv-linter = callPackage ../development/tools/analysis/dotenv-linter {};

```suggestion
  dotenv-linter = callPackage ../development/tools/analysis/dotenv-linter { };
```

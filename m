From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.FileFindRuleVCS: init at 1.08
Date: Thu, 24 Oct 2024 06:28:41 +0000
Message-ID: <199860.rc1814340878@nixpkgs.nixlore.dev>
In-Reply-To: <199860.patch.c639032da58f@nixpkgs.nixlore.dev>
References: <199860@nixpkgs.nixlore.dev> <199860.patch.c639032da58f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199860#discussion_r1814340878
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -9214,6 +9214,20 @@ let
>      };
>    };
>  
> +  FileFindRuleVCS = buildPerlPackage {
> +    pname = "File-Find-Rule-VCS";
> +    version = "1.08";

```suggestion
    version = "1.09";
```
New version released by now

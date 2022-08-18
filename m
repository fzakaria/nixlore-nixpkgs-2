From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] hebbot: init at 2.1
Date: Thu, 18 Aug 2022 20:11:58 +0000
Message-ID: <187178.rc949554003@nixpkgs.nixlore.dev>
In-Reply-To: <187178.patch.0e5f2dacc36a@nixpkgs.nixlore.dev>
References: <187178@nixpkgs.nixlore.dev> <187178.patch.0e5f2dacc36a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187178#discussion_r949554003
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3986,6 +3986,10 @@ with pkgs;
>  
>    hebcal = callPackage ../tools/misc/hebcal {};
>  
> +  hebbot = callPackage ../servers/matrix-hebbot {
> +     inherit (darwin.apple_sdk.frameworks) Security;

```suggestion
   inherit (darwin.apple_sdk.frameworks) Security;
```

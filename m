From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.protonup: init at 0.1.4
Date: Tue, 31 Aug 2021 15:56:30 +0000
Message-ID: <135948.rc699463844@nixpkgs.nixlore.dev>
In-Reply-To: <135948.patch.0eaaf539d867@nixpkgs.nixlore.dev>
References: <135948@nixpkgs.nixlore.dev> <135948.patch.0eaaf539d867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135948#discussion_r699463844
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5696,6 +5696,8 @@ in {
>  
>    protobuf3-to-dict = callPackage ../development/python-modules/protobuf3-to-dict { };
>  
> +  protonup = callPackage ../tools/package-management/protonup { };

```suggestion
  protonup = callPackage ../development/python-modules/protonup { };
```

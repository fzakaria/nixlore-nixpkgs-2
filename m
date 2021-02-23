From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-1.8: fix CVE-2016-8605
Date: Tue, 23 Feb 2021 11:23:50 +0000
Message-ID: <114093.rc580957279@nixpkgs.nixlore.dev>
In-Reply-To: <114093.patch.8d213e1ff98b@nixpkgs.nixlore.dev>
References: <114093@nixpkgs.nixlore.dev> <114093.patch.8d213e1ff98b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114093#discussion_r580957279
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/1.8.nix b/pkgs/development/interpreters/guile/1.8.nix
> @@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
>      libtool
>    ];
>  
> -  patches = [ ./cpp-4.5.patch ];
> +  patches = [ ./cpp-4.5.patch ./CVE-2016-8605.patch ];

```suggestion
  patches = [
    ./cpp-4.5.patch
    ./CVE-2016-8605.patch
  ];
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mongodb-6_0: init at 6.0.1
Date: Sat, 10 Sep 2022 18:26:24 +0000
Message-ID: <190548.rc967687316@nixpkgs.nixlore.dev>
In-Reply-To: <190548.patch.9f392269783b@nixpkgs.nixlore.dev>
References: <190548@nixpkgs.nixlore.dev> <190548.patch.9f392269783b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190548#discussion_r967687316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23267,6 +23267,13 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
>    };
>  
> +  mongodb-6_0 = callPackage ../servers/nosql/mongodb/6.0.nix {
> +    sasl = cyrus_sasl;

```suggestion
```
We might as well remove this. Also we should drop some older mongodb versions.

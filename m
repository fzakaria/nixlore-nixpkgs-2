From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mozwire: init at 0.4.1
Date: Wed, 19 Aug 2020 03:39:07 +0000
Message-ID: <95754.rc472646940@nixpkgs.nixlore.dev>
In-Reply-To: <95754.patch.2e3621ae1bbc@nixpkgs.nixlore.dev>
References: <95754@nixpkgs.nixlore.dev> <95754.patch.2e3621ae1bbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95754#discussion_r472646940
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3212,6 +3212,8 @@ in
>  
>    mcrcon = callPackage ../tools/networking/mcrcon {};
>  
> +  mozwire = callPackage ../tools/networking/mozwire {};

```suggestion
  mozwire = callPackage ../tools/networking/mozwire {
    inherit (darwin.apple_sdk.frameworks) Security;
  };
```

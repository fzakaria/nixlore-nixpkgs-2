From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarmac: init at 0.7.0
Date: Wed, 27 Jul 2022 00:13:08 +0000
Message-ID: <181760.rc930510606@nixpkgs.nixlore.dev>
In-Reply-To: <181760.patch.65c34b12c280@nixpkgs.nixlore.dev>
References: <181760@nixpkgs.nixlore.dev> <181760.patch.65c34b12c280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181760#discussion_r930510606
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16668,6 +16668,8 @@ with pkgs;
>  
>    taoup = callPackage ../tools/misc/taoup { };
>  
> +  tarmac = callPackage ../development/tools/tarmac { };

```suggestion
  tarmac = callPackage ../development/tools/tarmac {
    inherit (darwin.apple_sdk.frameworks) Security;
  };
```

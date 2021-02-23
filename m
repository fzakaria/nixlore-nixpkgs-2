From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Feature/add ring doorbell
Date: Tue, 23 Feb 2021 23:12:40 +0000
Message-ID: <114181.rc581457413@nixpkgs.nixlore.dev>
In-Reply-To: <114181.patch.fe1a3630227c@nixpkgs.nixlore.dev>
References: <114181@nixpkgs.nixlore.dev> <114181.patch.fe1a3630227c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114181#discussion_r581457413
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6897,6 +6897,8 @@ in {
>  
>    rig = callPackage ../development/python-modules/rig { };
>  
> +  ring_doorbell = callPackage ../development/python-modules/ring_doorbell { };

```suggestion
  ring-doorbell = callPackage ../development/python-modules/ring_doorbell { };
```
https://nixos.org/manual/nixpkgs/stable/#contributing

I think this also applies to `pname`.

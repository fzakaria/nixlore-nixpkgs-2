From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.vunit: init at 4.7.0
Date: Tue, 17 Oct 2023 16:49:51 +0000
Message-ID: <233474.rc1362465463@nixpkgs.nixlore.dev>
In-Reply-To: <233474.patch.3f28dd0fabbd@nixpkgs.nixlore.dev>
References: <233474@nixpkgs.nixlore.dev> <233474.patch.3f28dd0fabbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233474#discussion_r1362465463
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12795,6 +12795,8 @@ self: super: with self; {
>  
>    vulture = callPackage ../development/python-modules/vulture { };
>  
> +  vunit = callPackage ../development/python-modules/vunit { };

```suggestion
  vunit-hdl = callPackage ../development/python-modules/vunit-hdl { };
```

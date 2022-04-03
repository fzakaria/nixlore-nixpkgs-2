From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pylnk: Init at 0.4.2
Date: Sun, 03 Apr 2022 22:07:09 +0000
Message-ID: <166864.rc841283689@nixpkgs.nixlore.dev>
In-Reply-To: <166864.patch.d6ddf68c114b@nixpkgs.nixlore.dev>
References: <166864@nixpkgs.nixlore.dev> <166864.patch.d6ddf68c114b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166864#discussion_r841283689
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7122,6 +7122,8 @@ in {
>  
>    py-lru-cache = callPackage ../development/python-modules/py-lru-cache { };
>  
> +  pylnk3 = callPackage ../development/python-modules/pylnk3/default.nix

```suggestion
  pylnk3 = callPackage ../development/python-modules/pylnk3 { };
```

From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-emojicodes: init at 0.1.3
Date: Fri, 03 Feb 2023 03:34:13 +0000
Message-ID: <214300.rc1095323396@nixpkgs.nixlore.dev>
In-Reply-To: <214300.patch.21556bbb2a23@nixpkgs.nixlore.dev>
References: <214300@nixpkgs.nixlore.dev> <214300.patch.21556bbb2a23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214300#discussion_r1095323396
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9026,6 +9026,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) CoreServices;
>    };
>  
> +  mdbook-emoji = callPackage ../tools/text/mdbook-emoji { };

```suggestion
  mdbook-emojicodes = callPackage ../tools/text/mdbook-emojicodes { };
```

From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iay: init at 0.4.0
Date: Sun, 18 Dec 2022 19:28:45 +0000
Message-ID: <206688.rc1051653314@nixpkgs.nixlore.dev>
In-Reply-To: <206688.patch.1bf3622e485e@nixpkgs.nixlore.dev>
References: <206688@nixpkgs.nixlore.dev> <206688.patch.1bf3622e485e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206688#discussion_r1051653314
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14624,6 +14624,10 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
>  
> +  iay = callPackage ../tools/misc/iay {
> +    inherit (darwin.apple_sdk.frameworks) Security Foundation Cocoa;

```suggestion
    inherit (darwin.apple_sdk.frameworks) AppKit Security Foundation Cocoa;
```

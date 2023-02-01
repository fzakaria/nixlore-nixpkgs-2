From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty: 0.26.5 -> 0.27.0
Date: Wed, 01 Feb 2023 14:19:00 +0000
Message-ID: <213978.rc1093288764@nixpkgs.nixlore.dev>
In-Reply-To: <213978@nixpkgs.nixlore.dev>
References: <213978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213978#discussion_r1093288764
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2400,6 +2400,7 @@ with pkgs;
>    kermit-terminal = callPackage ../applications/terminal-emulators/kermit-terminal { };
>  
>    kitty = darwin.apple_sdk_11_0.callPackage ../applications/terminal-emulators/kitty {
> +    go = go_1_19;

```suggestion
```

it should be pretty safe to just use the top-level go.

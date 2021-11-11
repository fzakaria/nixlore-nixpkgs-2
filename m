From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hercules-ci-*, cachix: nix: 2.3 -> 2.4
Date: Thu, 11 Nov 2021 12:05:56 +0000
Message-ID: <145383.rc747444186@nixpkgs.nixlore.dev>
In-Reply-To: <145383.patch.2d1be9cd9a67@nixpkgs.nixlore.dev>
References: <145383@nixpkgs.nixlore.dev> <145383.patch.2d1be9cd9a67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145383#discussion_r747444186
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -209,6 +209,13 @@ common =
>      ];
>    });
>  
> +  # master: https://github.com/NixOS/nix/pull/5536
> +  # 2.4: https://github.com/NixOS/nix/pull/5537
> +  installNlohmannJsonPatch = fetchpatch {
> +    url = "https://github.com/NixOS/nix/pull/5536.diff";

```suggestion
    url = "https://github.com/NixOS/nix/commit/3884f7a69a57d8ecfcbcaae476ec2ff53ffbd549.patch";
```
that PR is not merged yet

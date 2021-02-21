From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs-fmt: 1.0.0 -> 1.1.0
Date: Sun, 21 Feb 2021 19:10:15 +0000
Message-ID: <113939.rc579851160@nixpkgs.nixlore.dev>
In-Reply-To: <113939.patch.3ae8bebc9e86@nixpkgs.nixlore.dev>
References: <113939@nixpkgs.nixlore.dev> <113939.patch.3ae8bebc9e86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113939#discussion_r579851160
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixpkgs-fmt/default.nix b/pkgs/tools/nix/nixpkgs-fmt/default.nix
> @@ -1,16 +1,16 @@
>  { lib, rustPlatform, fetchFromGitHub, fetchpatch }:

```suggestion
{ lib, rustPlatform, fetchFromGitHub }:
```

See https://github.com/NixOS/nixpkgs/pull/113939#issuecomment-782908253

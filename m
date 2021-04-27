From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bottom-rs: init at unstable-2021-04-27
Date: Tue, 27 Apr 2021 21:29:23 +0000
Message-ID: <120937.rc621614366@nixpkgs.nixlore.dev>
In-Reply-To: <120937.patch.0578c69945b5@nixpkgs.nixlore.dev>
References: <120937@nixpkgs.nixlore.dev> <120937.patch.0578c69945b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120937#discussion_r621614366
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bottom-rs/default.nix b/pkgs/tools/misc/bottom-rs/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, rustPlatform, fetchFromGitHub, }:

```suggestion
{ lib, rustPlatform, fetchFromGitHub }:
```

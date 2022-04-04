From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s-tui: 1.0.1 -> 1.1.3
Date: Mon, 04 Apr 2022 05:23:05 +0000
Message-ID: <165937.rc841374895@nixpkgs.nixlore.dev>
In-Reply-To: <165937.patch.a2b2594adea6@nixpkgs.nixlore.dev>
References: <165937@nixpkgs.nixlore.dev> <165937.patch.a2b2594adea6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165937#discussion_r841374895
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/s-tui/default.nix b/pkgs/tools/system/s-tui/default.nix
> @@ -1,25 +1,36 @@
> -{ lib, python3Packages }:
> +{ lib
> +, stdenv
> +, python3Packages
> +, runCommand

```suggestion
```

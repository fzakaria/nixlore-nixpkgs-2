From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacup: init at 1.1.0
Date: Tue, 30 May 2023 10:23:55 +0000
Message-ID: <224420.rc1210065660@nixpkgs.nixlore.dev>
In-Reply-To: <224420.patch.9ea4232765c7@nixpkgs.nixlore.dev>
References: <224420@nixpkgs.nixlore.dev> <224420.patch.9ea4232765c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224420#discussion_r1210065660
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/pacup/default.nix b/pkgs/tools/package-management/pacup/default.nix
> @@ -0,0 +1,29 @@
> +{ lib
> +, fetchFromGitHub
> +, python3Packages

```suggestion
, python3
```
is preferred.

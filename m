From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] gomod2nix: init at 1.3.0
Date: Tue, 23 Aug 2022 19:44:01 +0000
Message-ID: <188035.rc953047197@nixpkgs.nixlore.dev>
In-Reply-To: <188035.r1082745331@nixpkgs.nixlore.dev>
References: <188035@nixpkgs.nixlore.dev> <188035.r1082745331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188035#discussion_r953047197
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gomod2nix/builder/default.nix b/pkgs/development/tools/gomod2nix/builder/default.nix
> @@ -0,0 +1,387 @@
> +{ stdenv
> +, stdenvNoCC
> +, runCommand
> +, buildEnv
> +, lib
> +, fetchgit
> +, removeReferencesTo

`trimpath` in `GOFLAGS` handles this, `removeReferencesTo` and `preFixup` isn't needed.

```suggestion
```

From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] red: init at 0bfb499
Date: Sat, 22 Aug 2020 11:24:14 +0000
Message-ID: <90035.rc475080616@nixpkgs.nixlore.dev>
In-Reply-To: <90035.patch.e511f30d02c5@nixpkgs.nixlore.dev>
References: <90035@nixpkgs.nixlore.dev> <90035.patch.e511f30d02c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90035#discussion_r475080616
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/red/default.nix b/pkgs/tools/admin/red/default.nix
> @@ -0,0 +1,23 @@
> +{ buildGoModule, fetchFromGitHub, lib }:
> +
> +buildGoModule {
> +  pname = "red";
> +  version = "2019-04-04-unstable";

```suggestion
  version = "unstable-2019-04-04";
```

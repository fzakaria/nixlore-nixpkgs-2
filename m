From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] symfony-cli: init at 4.25.2
Date: Wed, 09 Jun 2021 15:05:52 +0000
Message-ID: <126356.rc648403499@nixpkgs.nixlore.dev>
In-Reply-To: <126356.patch.f1bbe0c2cacb@nixpkgs.nixlore.dev>
References: <126356@nixpkgs.nixlore.dev> <126356.patch.f1bbe0c2cacb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126356#discussion_r648403499
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/symfony-cli/default.nix b/pkgs/development/tools/symfony-cli/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenvNoCC, fetchurl, lib, testVersion, symfony-cli, unzip }:

```suggestion
{ stdenvNoCC, fetchurl, lib }:
```

remove the unused arguments.

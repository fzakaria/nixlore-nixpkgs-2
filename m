From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codespelunker: init at 1.0.0
Date: Mon, 05 Jun 2023 14:08:14 +0000
Message-ID: <236073.rc1218129006@nixpkgs.nixlore.dev>
In-Reply-To: <236073.patch.d334c136dedb@nixpkgs.nixlore.dev>
References: <236073@nixpkgs.nixlore.dev> <236073.patch.d334c136dedb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236073#discussion_r1218129006
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/codespelunker/default.nix b/pkgs/development/tools/codespelunker/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    owner = "boyter";
> +    repo = "cs";
> +    rev = "v${version}";
> +    hash = "sha256-NN/78paePdvYHQ4J2aQu56PvEciOXY8DxHd4ajfVCFU=";
> +  };
> +
> +  vendorHash = null;
> +

this removes the extra `csperf` and `parser` binaries which doesn't seem to be part of the main program

```suggestion

  subPackages = [ "." ];

```

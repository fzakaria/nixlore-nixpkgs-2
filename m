From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bonk: init at 0.3.2
Date: Sun, 06 Aug 2023 11:32:58 +0000
Message-ID: <194560.rc1285200010@nixpkgs.nixlore.dev>
In-Reply-To: <194560.patch.75c8b4cf2889@nixpkgs.nixlore.dev>
References: <194560@nixpkgs.nixlore.dev> <194560.patch.75c8b4cf2889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194560#discussion_r1285200010
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bonk/default.nix b/pkgs/tools/misc/bonk/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "bonk";
> +  version = "0.3.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "elliot40404";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-Y6Hia+B7kIvdvpuZwWGJBsn+pOBmMynXai4KWkNs4ck=";

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21

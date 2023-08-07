From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mw: init at unstable-2023-08-04
Date: Mon, 07 Aug 2023 14:34:05 +0000
Message-ID: <247731.rc1285958160@nixpkgs.nixlore.dev>
In-Reply-To: <247731.patch.c91052f6eab3@nixpkgs.nixlore.dev>
References: <247731@nixpkgs.nixlore.dev> <247731.patch.c91052f6eab3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247731#discussion_r1285958160
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mw/default.nix b/pkgs/tools/text/mw/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  # correctly substitute the usage message
> +  postPatch = ''
> +    substituteInPlace src/index.ts  --replace \
> +    '.usage("$0' '.usage("mw'
> +  '';
> +
> +  meta = {

I would keep those attributes sorted alphabetically.

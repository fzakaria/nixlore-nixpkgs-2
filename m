From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bwbasic: init at 3.20
Date: Tue, 23 Nov 2021 04:21:23 +0000
Message-ID: <146963.rc754794961@nixpkgs.nixlore.dev>
In-Reply-To: <146963.rc754733454@nixpkgs.nixlore.dev>
References: <146963@nixpkgs.nixlore.dev> <146963.rc754733454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146963#discussion_r754794961
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bwbasic/default.nix b/pkgs/development/interpreters/bwbasic/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "bwbasic";
> +  version = "3.20";
> +
> +  src = fetchzip {
> +    url = "mirror://sourceforge/project/bwbasic/bwbasic/version%203.20/bwbasic-3.20.zip";
> +    extension = "zip";

Ah thanks! Good to know. I am in favor of backups, for sure, so I've changed that.

Do you know if it's possible to make this work without writing my own unpackPhase (as the latest revision does)?

From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: fix several issues
Date: Wed, 05 Aug 2020 16:59:53 +0000
Message-ID: <94454.rc465871799@nixpkgs.nixlore.dev>
In-Reply-To: <94454.patch.e50e89e1a854@nixpkgs.nixlore.dev>
References: <94454@nixpkgs.nixlore.dev> <94454.patch.e50e89e1a854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94454#discussion_r465871799
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql-wal-receiver.nix b/nixos/tests/postgresql-wal-receiver.nix
> @@ -28,6 +28,9 @@ let
>      meta.maintainers = with maintainers; [ pacien ];
>  
>      machine = { ... }: {
> +      systemd.tmpfiles.rules = [

Maybe add a comment on why this is necessary.

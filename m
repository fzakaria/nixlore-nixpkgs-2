From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: fix several issues
Date: Wed, 05 Aug 2020 18:44:31 +0000
Message-ID: <94454.rc465930067@nixpkgs.nixlore.dev>
In-Reply-To: <94454.rc465871799@nixpkgs.nixlore.dev>
References: <94454@nixpkgs.nixlore.dev> <94454.rc465871799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94454#discussion_r465930067
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql-wal-receiver.nix b/nixos/tests/postgresql-wal-receiver.nix
> @@ -28,6 +28,9 @@ let
>      meta.maintainers = with maintainers; [ pacien ];
>  
>      machine = { ... }: {
> +      systemd.tmpfiles.rules = [

Thanks!

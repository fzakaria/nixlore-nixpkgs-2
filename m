From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cockroachdb-bin: init at 23.1.7
Date: Wed, 02 Aug 2023 15:18:00 +0000
Message-ID: <240683.rc1282058401@nixpkgs.nixlore.dev>
In-Reply-To: <240683.rc1281890888@nixpkgs.nixlore.dev>
References: <240683@nixpkgs.nixlore.dev> <240683.rc1281890888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240683#discussion_r1282058401
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/cockroachdb/cockroachdb-bin.nix b/pkgs/servers/sql/cockroachdb/cockroachdb-bin.nix
> @@ -6,21 +6,25 @@
>  
>  let
>    version = "23.1.7";
> -  name = "cockroachdb-${version}";
> +  name = "cockroachdb";

I totally missed/forgot that this also sets the name of the executable. Thanks for the catch. You are absolutely right.

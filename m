From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: enable pie
Date: Mon, 24 May 2021 06:00:30 +0000
Message-ID: <124188.rc637707311@nixpkgs.nixlore.dev>
In-Reply-To: <124188.rc637626842@nixpkgs.nixlore.dev>
References: <124188@nixpkgs.nixlore.dev> <124188.rc637626842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124188#discussion_r637707311
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -33,6 +33,8 @@ let
>        inherit sha256;
>      };
>  
> +    hardeningEnable = [ "pie" ];

Is `pie` not support on darwin by default?

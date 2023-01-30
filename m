From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] concord: init at 2.2.0
Date: Mon, 30 Jan 2023 16:42:10 +0000
Message-ID: <213598.rc1090876524@nixpkgs.nixlore.dev>
In-Reply-To: <213598.rc1090870473@nixpkgs.nixlore.dev>
References: <213598@nixpkgs.nixlore.dev> <213598.rc1090870473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213598#discussion_r1090876524
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/concord/default.nix b/pkgs/development/libraries/concord/default.nix
> @@ -12,16 +8,13 @@ stdenv.mkDerivation rec {
> [...]
> -    curl
> -  ];
> +  buildInputs = [ curl ];
>  
> -  installFlags = [
> -  	"PREFIX=${"out"}"
> -  ];
> +  installFlags = [ "PREFIX=${"out"}" ];

Okay, needs to stay, *but* please use seperate lines, diff and future changes…

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: makeWrapper buildInputs to nativeBuildInputs, makeWrapper: use proper shell when cross-compiling
Date: Fri, 19 Feb 2021 12:54:13 +0000
Message-ID: <112276.rc579163649@nixpkgs.nixlore.dev>
In-Reply-To: <112276.patch.e03c068af5c9@nixpkgs.nixlore.dev>
References: <112276@nixpkgs.nixlore.dev> <112276.patch.e03c068af5c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112276#discussion_r579163649
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/sqldeveloper/default.nix b/pkgs/development/tools/database/sqldeveloper/default.nix
> @@ -49,7 +49,7 @@ in
>      sha256 = "1h53gl41ydr7kim6q9ckg3xyhb0rhmwj7jnis0xz6vms52b3h59k";
>    };
>  
> -  buildInputs = [ makeWrapper unzip ];
> +  nativeBuildInputs = [ makeWrapper unzip ];

You did two things at once here.

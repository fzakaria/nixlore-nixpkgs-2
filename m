From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleek: init at 0.3.0
Date: Tue, 30 May 2023 16:57:39 +0000
Message-ID: <235020.rc1210565321@nixpkgs.nixlore.dev>
In-Reply-To: <235020.rc1210537022@nixpkgs.nixlore.dev>
References: <235020@nixpkgs.nixlore.dev> <235020.rc1210537022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235020#discussion_r1210565321
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/sleek/default.nix b/pkgs/development/tools/database/sleek/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  postPatch = ''
> +    ln -s --force ${./Cargo.lock} Cargo.lock
> +  '';
> +
> +  cargoLock.lockFile = ./Cargo.lock;
> +
> +  meta = with lib; {
> +    description = "Sleek is a CLI tool for formatting SQL";

@emilylange Thanks for the review, the `description` has been updated as your suggestion.

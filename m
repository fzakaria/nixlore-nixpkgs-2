From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-caller: 2.2.3 -> 2.3.0
Date: Thu, 10 Jun 2021 18:45:53 +0000
Message-ID: <126501.rc649437144@nixpkgs.nixlore.dev>
In-Reply-To: <126501.rc649430459@nixpkgs.nixlore.dev>
References: <126501@nixpkgs.nixlore.dev> <126501.rc649430459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126501#discussion_r649437144
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/proton-caller/default.nix b/pkgs/misc/emulators/proton-caller/default.nix
> @@ -1,31 +1,25 @@
> [...]
> -  nativeBuildInputs = [ installShellFiles ];
> -
> -  outputs = [ "out" "man" ];
> -
> -  postInstall = ''
> -    installManPage manual/proton-call.6
> -  '';
> +  outputs = [ "out" ];

There isn't a man page anymore for some reason.

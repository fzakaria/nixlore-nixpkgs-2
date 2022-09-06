From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: add emulatorAvailable
Date: Tue, 06 Sep 2022 18:46:06 +0000
Message-ID: <189314.rc964057017@nixpkgs.nixlore.dev>
In-Reply-To: <189314.rc961376540@nixpkgs.nixlore.dev>
References: <189314@nixpkgs.nixlore.dev> <189314.rc961376540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189314#discussion_r964057017
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -189,6 +189,9 @@ rec {
>          then "${pkgs.mmixware}/bin/mmix"
>          else throw "Don't know how to run ${final.config} executables.";
>  
> +        emulatorAvailable = pkgs:

how about now?

i want to keep the throw to have a clear message of why it fails instead of just `error: cannot coerce null to a string`

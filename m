From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veilid: init at 0.1.7
Date: Mon, 14 Aug 2023 20:06:38 +0000
Message-ID: <248581.rc1293918598@nixpkgs.nixlore.dev>
In-Reply-To: <248581.patch.bd69aeb4ed15@nixpkgs.nixlore.dev>
References: <248581@nixpkgs.nixlore.dev> <248581.patch.bd69aeb4ed15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248581#discussion_r1293918598
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/veilid/default.nix b/pkgs/tools/networking/veilid/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  outputs = [ "out" "lib" ];
> +
> +  postInstall = ''
> +    moveToOutput "lib" "$lib"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Veilid allows anyone to build a distributed, private app";

Description should not be self-referent.

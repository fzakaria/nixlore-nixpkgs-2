From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veilid: init at 0.1.7
Date: Mon, 14 Aug 2023 21:52:46 +0000
Message-ID: <248581.rc1294004371@nixpkgs.nixlore.dev>
In-Reply-To: <248581.rc1293918598@nixpkgs.nixlore.dev>
References: <248581@nixpkgs.nixlore.dev> <248581.rc1293918598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248581#discussion_r1294004371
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

Fine.
Just remember to remove the `.` at the end.

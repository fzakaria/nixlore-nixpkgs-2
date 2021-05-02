From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmv: 1.01b -> 2.0
Date: Sun, 02 May 2021 14:45:39 +0000
Message-ID: <116518.rc624706092@nixpkgs.nixlore.dev>
In-Reply-To: <116518.rc624705786@nixpkgs.nixlore.dev>
References: <116518@nixpkgs.nixlore.dev> <116518.rc624705786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116518#discussion_r624706092
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mmv/default.nix b/pkgs/tools/misc/mmv/default.nix
> @@ -1,49 +1,30 @@
> [...]
> -      ln -s mmv.1 "$out/share/man/man1/$variant.1"
> -    done
> -  '';
> +  nativeBuildInputs = [ gengetopt m4 git gnupg perl autoconf automake help2man pkg-config ];
> +  buildInputs = [ boehmgc ];
>  
>    meta = {
>      homepage = "http://linux.maruhn.com/sec/mmv.html";

Should I point to archive.org version, or GitHub?

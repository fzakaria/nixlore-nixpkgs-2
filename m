From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gammy: init at 0.9.58
Date: Mon, 13 Jul 2020 10:01:05 +0000
Message-ID: <93029.rc453537287@nixpkgs.nixlore.dev>
In-Reply-To: <93029.rc453389299@nixpkgs.nixlore.dev>
References: <93029@nixpkgs.nixlore.dev> <93029.rc453389299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93029#discussion_r453537287
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gammy/default.nix b/pkgs/tools/misc/gammy/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  buildInputs = [ libXxf86vm ];
> +
> +  installPhase = ''
> +    install gammy -Dt $out/bin/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A GUI tool for adjusting pixel brightness/temperature automatically or manually.";

I think the "automatically or manually" bit is important, I managed to shorten it to 64 chars though, so it should fit on one line in https://nixos.org/nixos/packages.html

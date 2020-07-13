From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gammy: init at 0.9.58
Date: Mon, 13 Jul 2020 01:12:53 +0000
Message-ID: <93029.rc453389224@nixpkgs.nixlore.dev>
In-Reply-To: <93029.patch.c3d8b83bc0b1@nixpkgs.nixlore.dev>
References: <93029@nixpkgs.nixlore.dev> <93029.patch.c3d8b83bc0b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93029#discussion_r453389224
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gammy/default.nix b/pkgs/tools/misc/gammy/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    install gammy -Dt $out/bin/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A GUI tool for adjusting pixel brightness/temperature automatically or manually.";
> +    homepage = "https://github.com/Fushko/gammy";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ atemu ];

Missing platforms.

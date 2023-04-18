From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webcord-vencord: init at 4.1.1
Date: Tue, 18 Apr 2023 12:09:55 +0000
Message-ID: <226343.rc1169938618@nixpkgs.nixlore.dev>
In-Reply-To: <226343.rc1169411037@nixpkgs.nixlore.dev>
References: <226343@nixpkgs.nixlore.dev> <226343.rc1169411037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226343#discussion_r1169938618
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/vencord-web-extension/default.nix b/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/vencord-web-extension/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  installPhase = ''
> +    cp -r dist/extension-unpacked $out
> +  '';
> +
> +  meta = with lib; {
> +    description = "Vencord web extension";
> +    homepage = "https://github.com/Vendicated/Vencord";
> +    platforms = [ "x86_64-linux" ];

Set `ESBUILD_BINARY_PATH` to `lib.getExe esbuild`.

From: "CardboardTurkey" <CardboardTurkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linearicons-free: init at v1.0.0
Date: Mon, 19 Jun 2023 10:56:39 +0000
Message-ID: <238205.rc1233890376@nixpkgs.nixlore.dev>
In-Reply-To: <238205.rc1233756645@nixpkgs.nixlore.dev>
References: <238205@nixpkgs.nixlore.dev> <238205.rc1233756645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238205#discussion_r1233890376
X-GitHub-Login: CardboardTurkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/linearicons-free/default.nix b/pkgs/data/fonts/linearicons-free/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    runHook preInstall
> +
> +    install -D -m444 -t $out/share/fonts/truetype $src/Desktop\ Font/Linearicons-Free.ttf
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {

done!

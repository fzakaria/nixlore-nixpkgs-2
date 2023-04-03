From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdecrypt: init at 4.8
Date: Mon, 03 Apr 2023 17:12:13 +0000
Message-ID: <224383.rc1156234714@nixpkgs.nixlore.dev>
In-Reply-To: <224383.rc1155555552@nixpkgs.nixlore.dev>
References: <224383@nixpkgs.nixlore.dev> <224383.rc1155555552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224383#discussion_r1156234714
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cdecrypt/default.nix b/pkgs/development/tools/cdecrypt/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  installPhase = ''
> +    install -Dm755 cdecrypt $out/bin/cdecrypt
> +  '';
> +
> +  meta = with lib; {
> +    description = "A utility that decrypts Wii U NUS content files.";
> +    homepage = "https://github.com/VitaSmith/cdecrypt";
> +    license = licenses.gpl3;

change applied in rebased commit.

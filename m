From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pokemonsay: init at unstable-2021-10-05
Date: Sun, 16 Oct 2022 15:06:59 +0000
Message-ID: <196265.rc996453868@nixpkgs.nixlore.dev>
In-Reply-To: <196265.patch.cc7646bfab46@nixpkgs.nixlore.dev>
References: <196265@nixpkgs.nixlore.dev> <196265.patch.cc7646bfab46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196265#discussion_r996453868
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pokemonsay/default.nix b/pkgs/tools/misc/pokemonsay/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  checkPhase = ''
> +    $out/bin/pokemonsay --list-pokemon
> +  '';
> +
> +  meta = with lib; {
> +    description = "Print pokemon in the CLI! An adaptation of the classic cowsay";
> +    homepage = "https://github.com/HRKings/pokemonsay-newgenerations";
> +    license = with licenses; [ mit unfree ]; # includes assets from nintendo

No. Remove the unfree or don't waste peoples time with this.

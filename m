From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] add ufetch-nixos package
Date: Sun, 05 Jul 2020 19:16:59 +0000
Message-ID: <91428.rc449909528@nixpkgs.nixlore.dev>
In-Reply-To: <91428.patch.5b0e5c956ceb@nixpkgs.nixlore.dev>
References: <91428@nixpkgs.nixlore.dev> <91428.patch.5b0e5c956ceb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91428#discussion_r449909528
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ufetch-nixos/default.nix b/pkgs/tools/misc/ufetch-nixos/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out
> +    cp ${src} $out
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Tiny system info for NixOS";
> +    homepage = "https://gitlab.com/jschx/-/blob/master/ufetch-nixos";

That URL returns a 404, did you mean `"https://gitlab.com/jschx/ufetch"`?

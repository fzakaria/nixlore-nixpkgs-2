From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] League of Moveable Type fonts: update
Date: Fri, 03 Feb 2023 06:06:20 +0000
Message-ID: <211936.rc1095387519@nixpkgs.nixlore.dev>
In-Reply-To: <211936.patch.d70d01a952af@nixpkgs.nixlore.dev>
References: <211936@nixpkgs.nixlore.dev> <211936.patch.d70d01a952af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211936#discussion_r1095387519
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/league-script-number-one/default.nix b/pkgs/data/fonts/league-script-number-one/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +    install -D -m444 -t $out/share/fonts/opentype $src/*.otf
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A modern, coquettish script font that sits somewhere between your high school girlfriend’s love notes and handwritten letters from the '20s.";

No trailing dot in descriptions, also keep the sentence short and clear, see [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) for guidelines.

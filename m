From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qosmic: init at 1.6.0
Date: Sun, 16 Aug 2020 12:33:40 +0000
Message-ID: <95574.rc471107675@nixpkgs.nixlore.dev>
In-Reply-To: <95574.patch.0e725da522e0@nixpkgs.nixlore.dev>
References: <95574@nixpkgs.nixlore.dev> <95574.patch.0e725da522e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95574#discussion_r471107675
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qosmic/default.nix b/pkgs/applications/graphics/qosmic/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    mv $out/usr/share $out/share
> +
> +    runHook postInstall
> +  '';
> +  meta = with lib; {
> +    description = "A cosmic recursive flame fractal editor";
> +    homepage = "https://github.com/bitsed/qosmic";
> +    license = licenses.gpl3;

`gpl3` is unclear, use `gpl3Plus` or `gpl3Only`. See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.

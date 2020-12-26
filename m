From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stochas: init at 1.3.4
Date: Sat, 26 Dec 2020 18:49:45 +0000
Message-ID: <107577.rc549019853@nixpkgs.nixlore.dev>
In-Reply-To: <107577.rc549017434@nixpkgs.nixlore.dev>
References: <107577@nixpkgs.nixlore.dev> <107577.rc549017434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107577#discussion_r549019853
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/stochas/default.nix b/pkgs/applications/audio/stochas/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    mkdir -p $out/lib/vst3
> +    cp -r stochas_artefacts/Release/VST3/Stochas.vst3 $out/lib/vst3
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Probabilistic polyrhythmic sequencer plugin";
> +    homepage = "https://stochas.org/";
> +    license = licenses.gpl3;

Done.

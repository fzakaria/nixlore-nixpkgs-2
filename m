From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melmatcheq.lv2: init at 0.1
Date: Wed, 04 Nov 2020 12:24:03 +0000
Message-ID: <102743.rc517305908@nixpkgs.nixlore.dev>
In-Reply-To: <102743.rc517292453@nixpkgs.nixlore.dev>
References: <102743@nixpkgs.nixlore.dev> <102743.rc517292453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102743#discussion_r517305908
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/melmatcheq.lv2/default.nix b/pkgs/applications/audio/melmatcheq.lv2/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  installFlags = [ "INSTALL_DIR=$(out)/lib/lv2" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/brummer10/MelMatchEQ.lv2";
> +    description = "a profiling EQ using a 26 step Mel Frequency Band";
> +    maintainers = [ maintainers.magnetophon ];
> +    license = licenses.gpl3;

Good catch, I opened [an issue](https://github.com/brummer10/MelMatchEQ.lv2/issues/1).

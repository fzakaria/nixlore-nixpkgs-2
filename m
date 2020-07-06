From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatmp3: init at 3.8
Date: Mon, 06 Jul 2020 06:33:52 +0000
Message-ID: <92296.rc450009781@nixpkgs.nixlore.dev>
In-Reply-To: <92296.patch.6329518af371@nixpkgs.nixlore.dev>
References: <92296@nixpkgs.nixlore.dev> <92296.patch.6329518af371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92296#discussion_r450009781
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/whatmp3/default.nix b/pkgs/applications/audio/whatmp3/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "whatmp3 transcodes audio files and creates torrents for them";
> +    homepage = "https://github.com/RecursiveForest/whatmp3";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ dominikh ];
> +  };

Missing platforms.

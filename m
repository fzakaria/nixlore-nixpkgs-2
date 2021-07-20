From: "benhylau" <benhylau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aether: init at 2.0.0-dev.15
Date: Tue, 20 Jul 2021 21:35:01 +0000
Message-ID: <130105.rc673509847@nixpkgs.nixlore.dev>
In-Reply-To: <130105.rc669117720@nixpkgs.nixlore.dev>
References: <130105@nixpkgs.nixlore.dev> <130105.rc669117720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130105#discussion_r673509847
X-GitHub-Login: benhylau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/aether/default.nix b/pkgs/applications/networking/aether/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    mimeType = "x-scheme-handler/aether";
> +  };
> +
> +  meta = with lib; {
> +    description = "Peer-to-peer ephemeral public communities";
> +    homepage = "https://getaether.net/";
> +    downloadPage = "https://getaether.net/download/";
> +    license = licenses.agpl3;

Hello, I'm from Aether. I have [clarified the license to be **AGPL-3.0-only**](https://github.com/aethereans/aether-app/commit/d054809743b03e0167299abb680a622888763a71) after speaking with @nehbit. Thanks!

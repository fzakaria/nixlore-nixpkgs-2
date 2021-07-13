From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nengo-gui: init at 0.4.8
Date: Tue, 13 Jul 2021 21:40:21 +0000
Message-ID: <130015.rc669129490@nixpkgs.nixlore.dev>
In-Reply-To: <130015@nixpkgs.nixlore.dev>
References: <130015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130015#discussion_r669129490
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nengo-gui/default.nix b/pkgs/development/python-modules/nengo-gui/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  meta = with lib; {
> +    description = "Nengo interactive visualizer";
> +    homepage    = "https://nengo.ai/";
> +    license     = licenses.unfreeRedistributable;
> +    maintainers = with maintainers; [ arjix ];
> +  };
> +}
> +

One final new line to much.

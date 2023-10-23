From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sink-rotate: init at 1.0.4
Date: Mon, 23 Oct 2023 17:39:08 +0000
Message-ID: <257997.rc1369034767@nixpkgs.nixlore.dev>
In-Reply-To: <257997.patch.3b1fa1b9af8d@nixpkgs.nixlore.dev>
References: <257997@nixpkgs.nixlore.dev> <257997.patch.3b1fa1b9af8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257997#discussion_r1369034767
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sink-rotate/package.nix b/pkgs/by-name/si/sink-rotate/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  buildInputs = [ pipewire wireplumber ];
> +
> +  meta = with lib; {
> +    description = ''Command that sets "next" PipeWire audio sink as default'';
> +    homepage = "https://github.com/mightyiam/sink-rotate";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ mightyiam ];

Could you add both the [mainProgram](https://nixos.org/manual/nixpkgs/stable/#var-meta-mainProgram) and [platforms](https://nixos.org/manual/nixpkgs/stable/#var-meta-platforms) meta attributes?

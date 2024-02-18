From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sink-rotate: init at 1.0.4
Date: Sun, 18 Feb 2024 07:05:57 +0000
Message-ID: <257997.rc1493628920@nixpkgs.nixlore.dev>
In-Reply-To: <257997.rc1369034767@nixpkgs.nixlore.dev>
References: <257997@nixpkgs.nixlore.dev> <257997.rc1369034767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257997#discussion_r1493628920
X-GitHub-Login: lassulus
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

since this depends on pipewire it seems we should restrict it to linux only

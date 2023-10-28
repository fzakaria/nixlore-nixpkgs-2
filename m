From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sink-rotate: init at 1.0.4
Date: Sat, 28 Oct 2023 07:22:18 +0000
Message-ID: <257997.rc1375188624@nixpkgs.nixlore.dev>
In-Reply-To: <257997.rc1369034767@nixpkgs.nixlore.dev>
References: <257997@nixpkgs.nixlore.dev> <257997.rc1369034767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257997#discussion_r1375188624
X-GitHub-Login: mightyiam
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

Done. Regarding platforms, I didn't get deep into it. I copied the value from the pipewire package.

From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rblake3sum: init at 0.4.0
Date: Wed, 06 Dec 2023 21:11:12 +0000
Message-ID: <259337.rc1417982412@nixpkgs.nixlore.dev>
In-Reply-To: <259337.rc1415776464@nixpkgs.nixlore.dev>
References: <259337@nixpkgs.nixlore.dev> <259337.rc1415776464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259337#discussion_r1417982412
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rblake3sum/default.nix b/pkgs/tools/security/rblake3sum/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [ Security ];
> +
> +  meta = with lib; {
> +    description = "A recursive blake3 digest (hash) of a file-system path";
> +    homepage = "https://github.com/rustshop/rblake3sum";
> +    license = [ licenses.mit ];
> +    maintainers = with maintainers; [ dpc ];

Do you mean this suggestion? If so, no: It was made before `meta.mainProgram` was added; it was just to add it.

From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam-book: init at 0.0.14.fix
Date: Sun, 04 Jul 2021 02:11:06 +0000
Message-ID: <129176.rc663433739@nixpkgs.nixlore.dev>
In-Reply-To: <129176.rc663429089@nixpkgs.nixlore.dev>
References: <129176@nixpkgs.nixlore.dev> <129176.rc663429089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129176#discussion_r663433739
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/beam-book/default.nix b/pkgs/tools/misc/beam-book/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/happi/theBeamBook";
> +    license = licenses.cc-by-40;
> +    description = "A description of the Erlang Runtime System ERTS and the virtual Machine BEAM";
> +    maintainers = with maintainers; [ KarlJoad ];
> +    outputsToInstall = [ "out" "pdf" ];

Similar to https://github.com/NixOS/nixpkgs/pull/129176#discussion_r663432988.

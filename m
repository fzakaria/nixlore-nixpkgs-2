From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bklk: init at unstable-2020-12-29
Date: Tue, 10 Aug 2021 20:01:51 +0000
Message-ID: <133397.rc686282293@nixpkgs.nixlore.dev>
In-Reply-To: <133397.patch.848798787ef4@nixpkgs.nixlore.dev>
References: <133397@nixpkgs.nixlore.dev> <133397.patch.848798787ef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133397#discussion_r686282293
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bklk/default.nix b/pkgs/applications/misc/bklk/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Ncurses Binary Clock";
> +    longDescription = "bklk is a simple binary clock for your terminal.";
> +    homepage = "https://github.com/Ruunyox/bklk";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.j0hax ];

I think `maintainers = with maintainers; [ j0hax ];` is conventional

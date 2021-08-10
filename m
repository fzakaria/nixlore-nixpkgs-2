From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bklk: init at unstable-2020-12-29
Date: Tue, 10 Aug 2021 20:26:00 +0000
Message-ID: <133397.rc686297422@nixpkgs.nixlore.dev>
In-Reply-To: <133397.rc686282293@nixpkgs.nixlore.dev>
References: <133397@nixpkgs.nixlore.dev> <133397.rc686282293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133397#discussion_r686297422
X-GitHub-Login: j0hax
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

Side effect of using the [hello](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/hello/default.nix) expression as a starter template

From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrobox: init at 1.2.13
Date: Wed, 16 Feb 2022 18:40:53 +0000
Message-ID: <160251.rc808342680@nixpkgs.nixlore.dev>
In-Reply-To: <160251.rc807915600@nixpkgs.nixlore.dev>
References: <160251@nixpkgs.nixlore.dev> <160251.rc807915600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160251#discussion_r808342680
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/distrobox/default.nix b/pkgs/applications/virtualization/distrobox/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    install -D -m 0644 man/man1/distrobox-rm.1 $out/share/man/man1/distrobox-rm
> +    install -D -m 0644 man/man1/distrobox-enter.1 $out/share/man/man1/distrobox-enter
> +    install -D -m 0644 man/man1/distrobox-enter.1 $out/share/man/man1/distrobox-enter
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Use any linux distribution inside your terminal. Enable both backward and forward compatibility with software and freedom to use whatever distribution you’re more comfortable with.";

Also, maybe I should patch the path to core utilities, but I don't think I should for docker or podman since the user that is responsible for installing one of the two.

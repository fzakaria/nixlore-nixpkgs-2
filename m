From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: init at v2.0.0
Date: Sun, 24 Apr 2022 14:26:11 +0000
Message-ID: <170077.rc857134657@nixpkgs.nixlore.dev>
In-Reply-To: <170077.rc857116696@nixpkgs.nixlore.dev>
References: <170077@nixpkgs.nixlore.dev> <170077.rc857116696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170077#discussion_r857134657
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/fastly/default.nix b/pkgs/misc/fastly/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    mkdir -p $out/bin
> +    install fastly $out/bin/fastly
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "fastly is an open-source command line tool for interacting with the Fastly API.";

ups. fixed :)

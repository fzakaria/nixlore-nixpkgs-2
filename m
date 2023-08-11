From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lilex: init at 2.200
Date: Fri, 11 Aug 2023 20:20:04 +0000
Message-ID: <241666.rc1291743017@nixpkgs.nixlore.dev>
In-Reply-To: <241666.patch.cc81b16847d2@nixpkgs.nixlore.dev>
References: <241666@nixpkgs.nixlore.dev> <241666.patch.cc81b16847d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241666#discussion_r1291743017
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/lilex/default.nix b/pkgs/data/fonts/lilex/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    runHook preInstall
> +
> +    install -Dm644 variable/*.ttf -t $out/share/fonts/lilex
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {

Please keep the `meta` attributes sorted alphabetically and remove the empty line (line 29).

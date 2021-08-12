From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] profetch: init at 0.1.6
Date: Thu, 12 Aug 2021 22:18:11 +0000
Message-ID: <133616.rc688121458@nixpkgs.nixlore.dev>
In-Reply-To: <133616.patch.61bae5655709@nixpkgs.nixlore.dev>
References: <133616@nixpkgs.nixlore.dev> <133616.patch.61bae5655709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133616#discussion_r688121458
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/profetch/default.nix b/pkgs/tools/misc/profetch/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  installPhase = ''
> +    install -Dm755 -t $out/bin profetch
> +  '';
> +
> +  meta = with lib; {
> +    description = "System Information Fetcher Written in GNU/Prolog";
> +    homepage = "https://github.com/RustemB/profetch";
> +    license = licenses.gpl3;

GPL3-only or GPL3+? Please clarify.

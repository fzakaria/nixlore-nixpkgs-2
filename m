From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flaresolverr: init at 3.0.2
Date: Tue, 28 Feb 2023 09:56:11 +0000
Message-ID: <214563.rc1119818789@nixpkgs.nixlore.dev>
In-Reply-To: <214563.rc1119814015@nixpkgs.nixlore.dev>
References: <214563@nixpkgs.nixlore.dev> <214563.rc1119814015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214563#discussion_r1119818789
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/flaresolverr/default.nix b/pkgs/servers/flaresolverr/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Proxy server to bypass Cloudflare protection";
> +    homepage = "https://github.com/FlareSolverr/FlareSolverr";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ julienmalka ];
> +    platforms = [ "x86_64-linux" ];

Nope, exact support is inter(chromedriver, xvfb-run) which is exactly x86_64-linux. I can write that in the plateforms field is you think it is useful.

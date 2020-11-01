From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] extra-container: init at 0.8
Date: Sun, 01 Nov 2020 15:06:53 +0000
Message-ID: <102354.rc515633066@nixpkgs.nixlore.dev>
In-Reply-To: <102354.patch.e02190a5d08e@nixpkgs.nixlore.dev>
References: <102354@nixpkgs.nixlore.dev> <102354.patch.e02190a5d08e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102354#discussion_r515633066
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/extra-container/default.nix b/pkgs/tools/virtualization/extra-container/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +      $out/bin/extra-container
> +  '';
> +
> +  meta = with lib; {
> +    description = "Run declarative containers without full system rebuilds";
> +    homepage = https://github.com/erikarvstedt/extra-container;
> +    license = licenses.mit;
> +    maintainers = [ maintainers.earvstedt ];

You are missing platforms.

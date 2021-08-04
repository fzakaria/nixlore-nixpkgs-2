From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Wed, 04 Aug 2021 13:33:35 +0000
Message-ID: <119719.rc682620157@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc682611965@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc682611965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r682620157
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/seafile-server/libevhtp.nix b/pkgs/servers/seafile-server/libevhtp.nix
> @@ -0,0 +1,27 @@
> [...]
> +  cmakeFlags = "-DEVHTP_DISABLE_SSL=ON -DEVHTP_BUILD_SHARED=ON";
> +
> +  meta = {
> +    description =
> +      "Create extremely-fast and secure embedded HTTP servers with ease.";
> +    homepage = "https://github.com/criticalstack/libevhtp";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ greizgh schmittlauch ];

Also, no period at the end of `meta.description`.

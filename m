From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Grpcio additions
Date: Sun, 23 Jul 2023 11:48:37 +0000
Message-ID: <245001.rc1271433090@nixpkgs.nixlore.dev>
In-Reply-To: <245001.rc1271431124@nixpkgs.nixlore.dev>
References: <245001@nixpkgs.nixlore.dev> <245001.rc1271431124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245001#discussion_r1271433090
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grpcio-health-checking/default.nix b/pkgs/development/python-modules/grpcio-health-checking/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  # no tests
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Standard Health Checking Service for gRPC";
> +    homepage = "https://pypi.org/project/grpcio-health-checking/";
> +    license = with licenses; [ ];
> +    maintainers = with maintainers; [ ];

Thanks for catching this!

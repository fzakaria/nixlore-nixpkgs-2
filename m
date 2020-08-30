From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mackerel-agent: init at 0.69.3
Date: Sun, 30 Aug 2020 18:02:29 +0000
Message-ID: <96679.rc479798502@nixpkgs.nixlore.dev>
In-Reply-To: <96679.rc479797383@nixpkgs.nixlore.dev>
References: <96679@nixpkgs.nixlore.dev> <96679.rc479797383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96679#discussion_r479798502
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/mackerel-agent/default.nix b/pkgs/servers/monitoring/mackerel-agent/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    ++ lib.optional (doCheck && !stdenv.isDarwin) nettools;
> +  buildInputs = binPath;
> +  binPath = lib.optional (!stdenv.isDarwin) iproute;
> +
> +  vendorSha256 = "0ahhz2dgg4ywnr8sbl52am8j40dg1vayxkd7v2njfrc0sz0npdsn";
> +
> +  subPackages = [ "." ];
> +

built the package without it, no, it does not.

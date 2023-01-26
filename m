From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ttfb: init at 1.6.0
Date: Thu, 26 Jan 2023 17:38:19 +0000
Message-ID: <212636.rc1088150721@nixpkgs.nixlore.dev>
In-Reply-To: <212636.patch.89bd9fcc57e5@nixpkgs.nixlore.dev>
References: <212636@nixpkgs.nixlore.dev> <212636.patch.89bd9fcc57e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212636#discussion_r1088150721
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ttfb/default.nix b/pkgs/development/tools/ttfb/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +      CLI-Tool to measure the TTFB (time to first byte) of HTTP(S) requests.";
> +    '';
> +    longDescription = ''
> +      CLI-Tool to measure the TTFB (time to first byte) of HTTP(S) requests.
> +      Additionally, this crate measures the times of DNS lookup, TCP connect,
> +      and TLS handshake.";
> +    '';
> +    homepage = "https://github.com/phip1611/ttfb";

It would be nice to set meta.changelog.

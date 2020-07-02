From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpromhttp: init at 0.1.1, build in combination with libprom
Date: Thu, 02 Jul 2020 04:53:38 +0000
Message-ID: <91908.rc448747992@nixpkgs.nixlore.dev>
In-Reply-To: <91908.rc448724441@nixpkgs.nixlore.dev>
References: <91908@nixpkgs.nixlore.dev> <91908.rc448724441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91908#discussion_r448747992
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/prometheus-client-c/default.nix b/pkgs/development/libraries/prometheus-client-c/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +        repo = "prometheus-client-c";
> +        rev = "v${version}";
> +        sha256 = "0g69s24xwrv5974acshrhnp6i8rpby8c6bhz15m3d8kpgjw3cm8f";
> +      };
> +
> +      nativeBuildInputs = [ cmake ];
> +      inherit buildInputs;
> +      doCheck = false;

Makes perfect sense: I will commit this suggestion, and then it can be squashed in at merge time.

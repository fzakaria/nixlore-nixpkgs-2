From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kthxbye: init at 0.15
Date: Sun, 25 Sep 2022 13:14:23 +0000
Message-ID: <190496.rc979405668@nixpkgs.nixlore.dev>
In-Reply-To: <190496.patch.5a93846946dd@nixpkgs.nixlore.dev>
References: <190496@nixpkgs.nixlore.dev> <190496.patch.5a93846946dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190496#discussion_r979405668
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/kthxbye.nix b/nixos/modules/services/monitoring/kthxbye.nix
> @@ -0,0 +1,159 @@
> [...]
> +
> +    listenAddress = mkOption {
> +      type = types.str;
> +      default = "0.0.0.0";
> +      description = mdDoc ''
> +        The address to listen on for HTTP requests.
> +      '';
> +      example = "0.0.0.0";

`example` shouldn't be the same as `default`. What are other realistic values? I'm not familiar with this service so I don't know. Would `127.0.0.1` be realistic?

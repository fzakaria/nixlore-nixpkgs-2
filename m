From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Sat, 05 Mar 2022 00:12:25 +0000
Message-ID: <158605.rc819993597@nixpkgs.nixlore.dev>
In-Reply-To: <158605.rc815501934@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.rc815501934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r819993597
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-synapse.nix b/nixos/modules/services/matrix/matrix-synapse.nix
> @@ -0,0 +1,768 @@
> [...]
> +      };
> +    };
> +
> +    environment.systemPackages = [ registerNewMatrixUser ];
> +  };
> +
> +  meta = {
> +    buildDocsInSandbox = false;

> it does mess with the readability of modules

*Personally* I consider that a deal breaker. While end user experience is very important, the maintainability of a module over a large set of NixOS developers is also very important.

/opinion

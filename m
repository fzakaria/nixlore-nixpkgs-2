From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Fri, 04 Mar 2022 22:38:30 +0000
Message-ID: <158605.rc819963570@nixpkgs.nixlore.dev>
In-Reply-To: <158605.rc815501934@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.rc815501934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r819963570
X-GitHub-Login: mweinelt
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

We can link to the example documentation for synapse master.

[`b16ff2c` (#158605)](https://github.com/NixOS/nixpkgs/pull/158605/commits/b16ff2cdbe9ef57ba6a94c40fe4cab361cc74c67)

From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Tue, 15 Nov 2022 15:25:11 +0000
Message-ID: <117126.rc1022932385@nixpkgs.nixlore.dev>
In-Reply-To: <117126@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#discussion_r1022932385
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/mastodon-ext.nix b/nixos/tests/web-apps/mastodon-ext.nix
> @@ -0,0 +1,253 @@
> [...]
> +
> +      security = {
> +        pki.certificateFiles = [ "${test-certificates}/root_ca.crt" ];
> +      };
> +    };
> +  };
> +
> +  testScript = ''

The test script is the same for both tests, right? Can you share it as a single file?

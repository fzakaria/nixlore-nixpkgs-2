From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: add PAT support
Date: Tue, 19 Jul 2022 10:53:35 +0000
Message-ID: <181823.rc924352363@nixpkgs.nixlore.dev>
In-Reply-To: <181823.patch.68a101f5d266@nixpkgs.nixlore.dev>
References: <181823@nixpkgs.nixlore.dev> <181823.patch.68a101f5d266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181823#discussion_r924352363
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/github-runner/query_registration_token.py b/nixos/modules/services/continuous-integration/github-runner/query_registration_token.py
> @@ -0,0 +1,85 @@
> [...]
> +        logging.info("Read token file is not a PAT; using as registration token")
> +        registration_token = token
> +
> +    return registration_token
> +
> +
> +if __name__ == "__main__":
> +    import argparse

Imports belong to the top of python files.

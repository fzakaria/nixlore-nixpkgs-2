From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gimme-aws-creds: init at 2.5.0
Date: Thu, 09 Feb 2023 20:51:05 +0000
Message-ID: <206598.rc1102010622@nixpkgs.nixlore.dev>
In-Reply-To: <206598.patch.d72c372c0c65@nixpkgs.nixlore.dev>
References: <206598@nixpkgs.nixlore.dev> <206598.patch.d72c372c0c65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206598#discussion_r1102010622
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/gimme-aws-creds/default.nix b/pkgs/tools/admin/gimme-aws-creds/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +        src = self.fetchPypi {
> +          inherit (oldAttrs) pname;
> +          inherit version;
> +          hash = "sha256-tF6JphCc/Lfxu1E3dqotZAjpXEgi+DolORi5RAg0Zuw=";
> +        };
> +      });
> +
> +      okta = super.okta.overridePythonAttrs (oldAttrs: rec {

Wait, why are initiating okta 2.8.0 but then pulling a much older version here?

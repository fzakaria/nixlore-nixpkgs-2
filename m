From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sigtop: init at 0.3.1
Date: Mon, 06 Jun 2022 16:02:05 +0000
Message-ID: <167497.rc890302376@nixpkgs.nixlore.dev>
In-Reply-To: <167497.patch.fe1ef16ea981@nixpkgs.nixlore.dev>
References: <167497@nixpkgs.nixlore.dev> <167497.patch.fe1ef16ea981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167497#discussion_r890302376
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/sigtop/default.nix b/pkgs/tools/backup/sigtop/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    # `portable` branch
> +    rev = "945c5844d25e2b130809334cbc8f3fa1cd85aaf9";
> +    sha256 = "1gmxyjx7kbr2n33aq84ipa2pfhrdw7v7ggz01qd54nqyvp8hdbzs";
> +  };
> +
> +  buildInputs = [ openssl ];
> +
> +  nativeBuildInputs = [ pkg-config ];

```suggestion
  nativeBuildInputs = [ pkg-config ];

  buildInputs = [ openssl ];
```

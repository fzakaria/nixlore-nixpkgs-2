From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailctl: init at 0.8.8
Date: Fri, 09 Jun 2023 10:33:12 +0000
Message-ID: <233295.rc1224141663@nixpkgs.nixlore.dev>
In-Reply-To: <233295.rc1224125113@nixpkgs.nixlore.dev>
References: <233295@nixpkgs.nixlore.dev> <233295.rc1224125113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233295#discussion_r1224141663
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mailctl/default.nix b/pkgs/tools/networking/mailctl/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    utf8-string
> +    warp
> +    yaml
> +  ];
> +
> +  description = "OAuth2 tool for mail clients";
> +  homepage = "https://sr.ht/~petrus/mailctl/";
> +  changelog = "https://git.sr.ht/~petrus/mailctl/refs/0.8.8";

Why do you think it's an IFD ?

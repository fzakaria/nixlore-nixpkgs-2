From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certstrap: use buildGoModule
Date: Thu, 23 Jun 2022 19:52:22 +0000
Message-ID: <177407.rc905401429@nixpkgs.nixlore.dev>
In-Reply-To: <177407.patch.7181e7bfa903@nixpkgs.nixlore.dev>
References: <177407@nixpkgs.nixlore.dev> <177407.patch.7181e7bfa903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177407#discussion_r905401429
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/certstrap/default.nix b/pkgs/tools/security/certstrap/default.nix
> @@ -1,21 +1,33 @@
> [...]
> +    longDescription = ''
> +      A simple certificate manager written in Go, to bootstrap your own
> +      certificate authority and public key infrastructure. Adapted from etcd-ca.
> +    '';
> +    homepage = "https://github.com/square/certstrap";
> +    changelog = "https://github.com/square/certstrap/releases/tag/${src.rev}";
>      license = licenses.asl20;
>      maintainers = with maintainers; [ volth ];

I wonder if we should remove volth from maintainers one day

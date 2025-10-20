From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/pam: add pwquality
Date: Mon, 20 Oct 2025 09:27:06 +0000
Message-ID: <158513.rc2444366188@nixpkgs.nixlore.dev>
In-Reply-To: <158513.rc2443350504@nixpkgs.nixlore.dev>
References: <158513@nixpkgs.nixlore.dev> <158513.rc2443350504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158513#discussion_r2444366188
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pam/pam-pwquality.nix b/nixos/tests/pam/pam-pwquality.nix
> @@ -0,0 +1,131 @@
> [...]
> +      "password"
> +    ];
> +
> +    enforce_for_root = true;
> +  };
> +in
> +{
> +  name = "pam-pwquality";

It's 99% testing pam focused functionality still so yeah I'll move it back

From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sirikali: init at 1.5.1
Date: Sat, 02 Sep 2023 08:14:46 +0000
Message-ID: <237080.rc1313776919@nixpkgs.nixlore.dev>
In-Reply-To: <237080.patch.cecfb9af77e0@nixpkgs.nixlore.dev>
References: <237080@nixpkgs.nixlore.dev> <237080.patch.cecfb9af77e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237080#discussion_r1313776919
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sirikali/default.nix b/pkgs/tools/security/sirikali/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    encfs
> +    fscrypt-experimental
> +    gocryptfs
> +    securefs
> +    sshfs
> +  ]
> +  ++ lib.optionals (!noKWallet) [ libsecret ]
> +  ++ lib.optionals (!noLibsecret) [ kwallet ]

These have to be changed accordingly.

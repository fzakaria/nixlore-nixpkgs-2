From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Wed, 19 Jul 2023 12:29:57 +0000
Message-ID: <194310.rc1268005796@nixpkgs.nixlore.dev>
In-Reply-To: <194310.rc1266597117@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev> <194310.rc1266597117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#discussion_r1268005796
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl-impersonate/default.nix b/pkgs/tools/networking/curl-impersonate/default.nix
> @@ -1,27 +1,181 @@
> [...]
> +
> +        src = passthru.deps."boringssl.zip";
> +        vendorHash = "sha256-ISmRdumckvSu7hBXrjvs5ZApShDiGLdD3T5B0fJ1x2Q=";
> +
> +        nativeBuildInputs = [ unzip ];
> +
> +        proxyVendor = true;
> +      }).go-modules;

Checked: that's now in `staging-next` even. Unfortunate timing indeed.

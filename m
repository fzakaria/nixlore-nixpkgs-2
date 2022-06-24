From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talosctl: 1.0.6 -> 1.1.0
Date: Fri, 24 Jun 2022 08:13:52 +0000
Message-ID: <178534.rc905829865@nixpkgs.nixlore.dev>
In-Reply-To: <178534.rc905809814@nixpkgs.nixlore.dev>
References: <178534@nixpkgs.nixlore.dev> <178534.rc905809814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178534#discussion_r905829865
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/talosctl/default.nix b/pkgs/applications/networking/cluster/talosctl/default.nix
> @@ -56,5 +35,8 @@ buildGoModule rec {
>      homepage = "https://www.talos.dev/";
>      license = licenses.mpl20;
>      maintainers = with maintainers; [ flokli ];
> +    # requires >= 10.14 SDK https://github.com/NixOS/nixpkgs/issues/101229
> +    # Undefined symbols for architecture x86_64: "_SecTrustEvaluateWithError"

yes, aarch64 is fine.

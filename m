From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jami-*: 20211005.2.251ac7d -> 20211104.2.e80361d
Date: Sun, 21 Nov 2021 00:50:19 +0000
Message-ID: <146775.rc753731430@nixpkgs.nixlore.dev>
In-Reply-To: <146775.rc753704842@nixpkgs.nixlore.dev>
References: <146775@nixpkgs.nixlore.dev> <146775.rc753704842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146775#discussion_r753731430
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jami/daemon.nix b/pkgs/applications/networking/instant-messengers/jami/daemon.nix
> @@ -57,9 +58,19 @@ let
> [...]
>      {
> +      inherit version;
> +
> +      src = fetchFromGitHub {
> +        owner = "savoirfairelinux";
> +        repo = "pjproject";
> +        rev = version;
> +        sha256 = "0skz6ld4w1nriw4khf05f0yh42mfdc9g28fbbnkxlk2qrdd766ac";

No. I don't know how to do that.

From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: 0.2.1 -> 0.6.0
Date: Sun, 18 Jun 2023 17:56:21 +0000
Message-ID: <237912.rc1233352065@nixpkgs.nixlore.dev>
In-Reply-To: <237912.patch.4a40e22af27f@nixpkgs.nixlore.dev>
References: <237912@nixpkgs.nixlore.dev> <237912.patch.4a40e22af27f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237912#discussion_r1233352065
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/ly/default.nix b/pkgs/applications/display-managers/ly/default.nix
> @@ -1,19 +1,20 @@
> [...]
>    src = fetchFromGitHub {
> -    owner = "cylgom";
> +    owner = "fairyglade";
>      repo = "ly";
> -    rev = version;
> -    sha256 = "16gjcrd4a6i4x8q8iwlgdildm7cpdsja8z22pf2izdm6rwfki97d";
> +    rev = "v${version}";
> +    sha256 = "1vpcdswdr50qnpphvfywck6ksxb7qmljbml4hjy0hsdx6blc7igg";

Use `hash` in place of `sha256`.

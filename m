From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stellar-core: 0.5.1 -> 17.0.0
Date: Tue, 18 May 2021 17:00:28 +0000
Message-ID: <123294.rc634586636@nixpkgs.nixlore.dev>
In-Reply-To: <123294.rc633935941@nixpkgs.nixlore.dev>
References: <123294@nixpkgs.nixlore.dev> <123294.rc633935941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123294#discussion_r634586636
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/stellar-core.nix b/pkgs/applications/blockchains/stellar-core.nix
> @@ -1,29 +1,25 @@
> [...]
> -    url = "https://github.com/stellar/stellar-core.git";
> -    rev = "refs/tags/v${version}";
> -    sha256 = "0ldw3qr0sajgam38z2w2iym0214ial6iahbzx3b965cw92n8n88z";
> +  src = fetchFromGitHub {
> +    owner = "stellar";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1bq5j69zb9bhkqmz7mkz5s47p385szjd9pvm3pp3h898qc5m6am8";

I'm glad it's not just me somehow! Thank you for that link, I will try out some workarounds.

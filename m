From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsteg: init at 0.2.2
Date: Mon, 22 Mar 2021 06:58:05 +0000
Message-ID: <107190.rc598463139@nixpkgs.nixlore.dev>
In-Reply-To: <107190.rc598361877@nixpkgs.nixlore.dev>
References: <107190@nixpkgs.nixlore.dev> <107190.rc598361877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107190#discussion_r598463139
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/zsteg/gemset.nix b/pkgs/tools/security/zsteg/gemset.nix
> @@ -0,0 +1,44 @@
> [...]
> +    source = {
> +      remotes = ["https://rubygems.org"];
> +      sha256 = "1mwajlsgs27449n2yf2f9hz8g46qv9bz9f58i9cz1jg58spvpxpk";
> +      type = "gem";
> +    };
> +    version = "0.2.2";
> +  };
> +}

This file is what I mentioned above. This is generad by running ```$(nix-build '<nixpkgs>' -A bundix --no-out-link)/bin/bundix --magic``` which is stated by [Ruby section of Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#sec-language-ruby). To me, changing machine generated files is a hack.

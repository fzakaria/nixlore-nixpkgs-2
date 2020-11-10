From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glimpse: init at 0.2.0
Date: Tue, 10 Nov 2020 21:29:08 +0000
Message-ID: <103288.rc520885257@nixpkgs.nixlore.dev>
In-Reply-To: <103288.patch.ae6023bfda58@nixpkgs.nixlore.dev>
References: <103288@nixpkgs.nixlore.dev> <103288.patch.ae6023bfda58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103288#discussion_r520885257
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/glimpse/plugins/default.nix b/pkgs/applications/graphics/glimpse/plugins/default.nix
> @@ -0,0 +1,199 @@
> [...]
> +        sha256 = "1jj3n7spkjc63aipwdqsvq9gi07w13bb1v8iqzvxwzld2kxa3c8w";
> +      };
> +
> +      buildInputs = with pkgs; [ lensfun gexiv2 ];
> +
> +      installPhase = "
> +      installPlugins gimp-lensfun
> +    ";

broken indent

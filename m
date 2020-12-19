From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unused: init at 0.2.1
Date: Sat, 19 Dec 2020 07:54:08 +0000
Message-ID: <107077.rc546207788@nixpkgs.nixlore.dev>
In-Reply-To: <107077@nixpkgs.nixlore.dev>
References: <107077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107077#discussion_r546207788
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/unused/default.nix b/pkgs/development/tools/unused/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  cargoSha256 = "1c0gj2wp0nydv0binxj3ikm5sm6y5z3pklp5b06dgvq02licz57a";
> +
> +  meta = with stdenv.lib; {
> +    description = "A tool to identify potentially unused code";
> +    homepage = "https://unused.codes";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.lrworth ];
> +    platforms = platforms.all;

```suggestion
```

Set to the right value by buildRustPackage. It is only required if the set of platforms is smaller than the one set.

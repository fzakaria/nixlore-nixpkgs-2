From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sfeed: init at 0.9.20
Date: Thu, 24 Dec 2020 00:20:16 +0000
Message-ID: <107173.rc548328834@nixpkgs.nixlore.dev>
In-Reply-To: <107173.patch.7a8f5d059b5f@nixpkgs.nixlore.dev>
References: <107173@nixpkgs.nixlore.dev> <107173.patch.7a8f5d059b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107173#discussion_r548328834
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sfeed/default.nix b/pkgs/tools/misc/sfeed/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  installPhase = ''
> +    mkdir $out
> +    make install PREFIX=$out
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://codemadness.org/sfeed-simple-feed-parser.html";
> +    description = "a RSS and Atom parser (and some format programs)";

```suggestion
    description = "RSS and Atom parser (and some format programs)";
```

Sorry, for the nitpicking. Description should start with a [capital letter](https://nixos.org/manual/nixpkgs/stable/#sec-standard-meta-attributes).

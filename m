From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxigraph: init at 0.3.11
Date: Wed, 01 Feb 2023 19:56:57 +0000
Message-ID: <214014.rc1093671262@nixpkgs.nixlore.dev>
In-Reply-To: <214014.patch.1fe9b60df985@nixpkgs.nixlore.dev>
References: <214014@nixpkgs.nixlore.dev> <214014.patch.1fe9b60df985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214014#discussion_r1093671262
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/oxigraph/default.nix b/pkgs/servers/oxigraph/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/oxigraph/oxigraph";
> +    description = "SPARQL graph database";
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ astro ];
> +    licenses = with licenses; [ asl20 mit ];

```suggestion
    license = with licenses; [ asl20 mit ];
```

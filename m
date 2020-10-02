From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rgxg: Init at 0.1.2
Date: Fri, 02 Oct 2020 13:53:48 +0000
Message-ID: <99302.rc498836064@nixpkgs.nixlore.dev>
In-Reply-To: <99302.patch.d867f7a14b3b@nixpkgs.nixlore.dev>
References: <99302@nixpkgs.nixlore.dev> <99302.patch.d867f7a14b3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99302#discussion_r498836064
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/rgxg/default.nix b/pkgs/tools/text/rgxg/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = ''rgxg (ReGular eXpression Generator) is a C library and a command-line tool
> +    to generate (extended) regular expressions.'';
> +    license = licenses.zlib;
> +    maintainers = with maintainers; [ hloeffler ];
> +    homepage = "https://rgxg.github.io/";
> +    downloadPage = "https://github.com/rgxg/rgxg/releases";
> +    inherit version;

Not needed.

```suggestion
```

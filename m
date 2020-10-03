From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rgxg: init at 0.1.2
Date: Sat, 03 Oct 2020 13:43:17 +0000
Message-ID: <99422.rc499149001@nixpkgs.nixlore.dev>
In-Reply-To: <99422.patch.90e603fcecf4@nixpkgs.nixlore.dev>
References: <99422@nixpkgs.nixlore.dev> <99422.patch.90e603fcecf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99422#discussion_r499149001
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/rgxg/default.nix b/pkgs/tools/text/rgxg/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  outputs = [ "bin" "doc" "man" "dev" "lib" "out" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A C library and a command-line tool to generate (extended) regular expressions";
> +    license = licenses.zlib;
> +    maintainers = with maintainers; [ hloeffler ];
> +    homepage = "https://rgxg.github.io/";
> +    downloadPage = "https://github.com/rgxg/rgxg/releases";

```suggestion
```

Not really needed. 

`downloadPage` is used when the download page is not obvious **and** if it is needed by some external update script.

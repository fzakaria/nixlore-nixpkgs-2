From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swego: init at 0.7
Date: Sun, 24 Jan 2021 15:26:50 +0000
Message-ID: <108106.rc563308336@nixpkgs.nixlore.dev>
In-Reply-To: <108106.patch.79a93b5bb589@nixpkgs.nixlore.dev>
References: <108106@nixpkgs.nixlore.dev> <108106.patch.79a93b5bb589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108106#discussion_r563308336
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/swego/default.nix b/pkgs/servers/swego/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    longDescription = ''
> +      Swiss army knife Webserver in Golang. Similar to the Python
> +      SimpleHTTPServer but with many features.
> +    '';
> +    homepage = "https://github.com/nodauf/Swego";
> +    license = with licenses; [ gpl2Only ];
> +    maintainers = with maintainers; [ fab ];
> +    # There is an issue with darwin

```suggestion
    # darwin crashes with:
    # src/controllers/parsingArgs.go:130:4: undefined: PrintEmbeddedFiles
```

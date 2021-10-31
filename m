From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mailman related updates
Date: Sun, 31 Oct 2021 10:04:25 +0000
Message-ID: <142153.rc739787241@nixpkgs.nixlore.dev>
In-Reply-To: <142153.patch.a997abfb2843@nixpkgs.nixlore.dev>
References: <142153@nixpkgs.nixlore.dev> <142153.patch.a997abfb2843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142153#discussion_r739787241
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailman/default.nix b/pkgs/servers/mail/mailman/default.nix
> @@ -1,23 +1,50 @@
> [...]
> +          sha256 = "sha256-oh/t67P7j2u7ulGhERTwjHhwk3cFE4TJxerVcF7pOlE=";
> +        };
> +      });
> +    };
> +  };
> +
> +in
> +with python.pkgs;

I'm not sure, but I believe it's a convention to list all dependencies individually at the top of the file (as function arguments). I'd vote to keep that as it was and remove this `with` statement.
```suggestion
```

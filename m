From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jack-passthrough: init at 2021-9-25
Date: Wed, 06 Dec 2023 23:06:29 +0000
Message-ID: <250991.rc1418083997@nixpkgs.nixlore.dev>
In-Reply-To: <250991.patch.576f53928018@nixpkgs.nixlore.dev>
References: <250991@nixpkgs.nixlore.dev> <250991.patch.576f53928018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250991#discussion_r1418083997
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jack-passthrough/default.nix b/pkgs/applications/audio/jack-passthrough/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    longDescription = ''
> +      Creates a JACK passthrough client with an arbitrary name and number of
> +      ports. Common uses include tricking stubborn applications into creating
> +      more ports than they normally would or to prevent them from
> +      auto-connecting to certain things.
> +    '';
> +    # license unknown: https://github.com/guysherman/jack-passthrough/issues/2
> +    license = licenses.gpl2;

```suggestion
    license = licenses.unfree;
```

Software is by default unfree, unless explicitly stated otherwise

From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler: new package
Date: Thu, 30 Jun 2022 21:47:16 +0000
Message-ID: <178813.rc911468686@nixpkgs.nixlore.dev>
In-Reply-To: <178813.patch.84a29ac20803@nixpkgs.nixlore.dev>
References: <178813@nixpkgs.nixlore.dev> <178813.patch.84a29ac20803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178813#discussion_r911468686
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/jprofiler/default.nix b/pkgs/development/tools/java/jprofiler/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +    # by some reason undmg can't open it with error
> +    #   Couldn't open extents tree
> +    #   error: could not get volume
> +    nativeBuildInputs = [ makeWrapper undmg ];
> +    # unpackPhase = ''
> +    #   7z x ${src}
> +    # '';

Please don't leave commented out code, it will only confuse people. If you think that this must be kept, add a comment explaining why.
```suggestion
```

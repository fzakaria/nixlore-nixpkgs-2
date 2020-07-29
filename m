From: "syberant" <syberant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scas: init at 0.4.6
Date: Wed, 29 Jul 2020 14:23:07 +0000
Message-ID: <94165.rc462338722@nixpkgs.nixlore.dev>
In-Reply-To: <94165.patch.a05e80920511@nixpkgs.nixlore.dev>
References: <94165@nixpkgs.nixlore.dev> <94165.patch.a05e80920511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94165#discussion_r462338722
X-GitHub-Login: syberant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scas/default.nix b/pkgs/development/compilers/scas/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    repo = "scas";
> +    rev = "${version}";
> +    sha256 = "1c6s9nivbwgv0f8n7j73h54ydgqw5dcpq8l752dfrnqg3kv3nn0h";
> +  };
> +  nativeBuildInputs = [ cmake ];
> +  installTargets = [ "install" ];
> +  hardeningDisable = [ "format" ];
> +    meta = with stdenv.lib; {


```suggestion
  meta = with stdenv.lib; {
```
Tiny nitpick here, meta has the wrong indentation level.

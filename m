From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Mon, 22 Mar 2021 02:05:29 +0000
Message-ID: <112477.rc598383532@nixpkgs.nixlore.dev>
In-Reply-To: <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r598383532
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
> @@ -0,0 +1,93 @@
> [...]
> +    # TODO document how to handle RELEASE_COOKIE
> +    # secrets should not be in the nix store.
> +    # This is only used for connecting multiple nodes
> +    rm $out/releases/COOKIE
> +  '';
> +  # TODO figure out how to do a Fixed Output Derivation and add the output hash
> +  # This doesn't play well at the moment with Phoenix projects
> +  # for example who have frontend dependencies

```suggestion
  # for example that have frontend dependencies
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl-debug-adapter: init at 1.0.5
Date: Sun, 03 Dec 2023 19:12:01 +0000
Message-ID: <259741.rc1413186024@nixpkgs.nixlore.dev>
In-Reply-To: <259741.patch.e6656031649f@nixpkgs.nixlore.dev>
References: <259741@nixpkgs.nixlore.dev> <259741.patch.e6656031649f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259741#discussion_r1413186024
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perl-debug-adapter/package.nix b/pkgs/by-name/pe/perl-debug-adapter/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +  passthru = {
> +    inherit perlInterpreter;
> +  };
> +
> +  meta = {
> +    # Upstream doesn't provide an official 1 line description, so this is a
> +    # certain paraphrase over one of the sentences in the README.

```suggestion
```
that's fine

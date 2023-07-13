From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Thu, 13 Jul 2023 22:27:24 +0000
Message-ID: <237439.rc1263105155@nixpkgs.nixlore.dev>
In-Reply-To: <237439.rc1263022748@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.rc1263022748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1263105155
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/named-hierarchy/default.nix b/pkgs/test/named-hierarchy/default.nix
> @@ -0,0 +1,184 @@
> [...]
> +  semanticResult =
> +    if semanticErrors == [] then
> +      builtins.trace "Semantic evaluation checks for pkgs/by-name successfull" null
> +    else
> +      throw ''
> +        Semantic evaluation checks for pkgs/by-name failed:
> +        ${lib.concatStrings semanticErrors}'';
> +

Yes there's a TODO in the PR description to "Test the checks", will definitely do this!

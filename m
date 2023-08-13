From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/options: add mkAllocModule
Date: Sun, 13 Aug 2023 17:09:47 +0000
Message-ID: <248736.rc1292827314@nixpkgs.nixlore.dev>
In-Reply-To: <248736.rc1292783914@nixpkgs.nixlore.dev>
References: <248736@nixpkgs.nixlore.dev> <248736.rc1292783914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248736#discussion_r1292827314
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -187,6 +189,188 @@ rec {
> [...]
> +    conflicts and invalid candidates and suggest values for these cases that
> +    must be explicitly set.
> +
> +    See RFC 0159 for more specification details.
> +  */
> +  mkAllocModule = {
> +    # ---- begin of passthru parameters to the outer mkOption
> +    example ? null,

Documentation added

I also used XML comments in those section comments to guide the ones reading code without messing up with the generated documentation

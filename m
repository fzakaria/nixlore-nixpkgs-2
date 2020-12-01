From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [Reverted] Module-builtin assertions, disabling assertions and submodule assertions
Date: Tue, 01 Dec 2020 16:54:00 +0000
Message-ID: <97023.rc533567793@nixpkgs.nixlore.dev>
In-Reply-To: <97023.rc533277054@nixpkgs.nixlore.dev>
References: <97023@nixpkgs.nixlore.dev> <97023.rc533277054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97023#discussion_r533567793
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -116,6 +129,75 @@ rec {
> [...]
> +                description = ''
> +                  Whether to enable this check.
> +                '';
> +                default = true;
> +                type = types.bool;
> +              };
> +
> +              options.assertion = mkOption {

Yeah I guess that's a good point, I'll change it to `check`

From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Sat, 14 Oct 2023 12:35:38 +0000
Message-ID: <260006.rc1359369508@nixpkgs.nixlore.dev>
In-Reply-To: <260006.rc1359229645@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev> <260006.rc1359229645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#discussion_r1359369508
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -1,887 +1,675 @@
> [...]
> -      }
> -
> -      ${ optionalString  (cfg.ssl != null) (createSSLOptsStr cfg.ssl) }
> -
> -      admins = ${toLua cfg.admins}
> -
> -      -- we already build with libevent, so we can just enable it for a more performant server
> -      use_libevent = true

Yeah this is a change but a change that should have already been merged in another PR and not opinionated, just what we supposed to do.

From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rebar3 release: add pname
Date: Wed, 07 Jul 2021 23:37:42 +0000
Message-ID: <129498.rc665771924@nixpkgs.nixlore.dev>
In-Reply-To: <129498.rc665646456@nixpkgs.nixlore.dev>
References: <129498@nixpkgs.nixlore.dev> <129498.rc665646456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129498#discussion_r665771924
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/rebar3-release.nix b/pkgs/development/beam-modules/rebar3-release.nix
> @@ -6,6 +6,7 @@
>  }:
>  
>  { name

I agree with making name optional. The only problem is what happens in the meanwhile, while there are still packages that have a name and no pname. Should we change those at the same time? (like erlang-ls...)
I made name default to null. Perhaps we can remove it as an input parameter altogether and change the other packages?
It would be a breaking change for everybody else using this.

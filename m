From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rebar3 release: add pname
Date: Thu, 08 Jul 2021 10:05:41 +0000
Message-ID: <129498.rc666054686@nixpkgs.nixlore.dev>
In-Reply-To: <129498.rc665646456@nixpkgs.nixlore.dev>
References: <129498@nixpkgs.nixlore.dev> <129498.rc665646456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129498#discussion_r666054686
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/rebar3-release.nix b/pkgs/development/beam-modules/rebar3-release.nix
> @@ -6,6 +6,7 @@
>  }:
>  
>  { name

Trying to remove name, let's see what the ci says.
@dlesl since you are probably going to be one affected by removing name, will you be ok? I don't feel it's a big change, but just want to be sure.

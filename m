From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rebar3 release: add pname
Date: Wed, 07 Jul 2021 21:07:29 +0000
Message-ID: <129498.rc665706833@nixpkgs.nixlore.dev>
In-Reply-To: <129498.rc665647639@nixpkgs.nixlore.dev>
References: <129498@nixpkgs.nixlore.dev> <129498.rc665647639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129498#discussion_r665706833
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/rebar3-release.nix b/pkgs/development/beam-modules/rebar3-release.nix
> @@ -48,7 +49,7 @@ let
>      self: stdenv.mkDerivation (attrs // {
>  
>        name = "${name}-${version}";

```suggestion
      name = "${pname}-${version}";
```

From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] BEAM docs: recommend `nix-shell -p` and `shell.nix` instead of `nix-env`
Date: Thu, 14 Sep 2023 15:27:57 +0000
Message-ID: <255131.rc1326132068@nixpkgs.nixlore.dev>
In-Reply-To: <255131.patch.0e5bd2131469@nixpkgs.nixlore.dev>
References: <255131@nixpkgs.nixlore.dev> <255131.patch.0e5bd2131469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255131#discussion_r1326132068
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
> @@ -44,10 +44,24 @@ There is also a `buildMix` helper, whose behavior is closer to that of `buildErl
>  
>  ## How to Install BEAM Packages {#how-to-install-beam-packages}
>  
> -BEAM builders are not registered at the top level, simply because they are not relevant to the vast majority of Nix users. To install any of those builders into your profile, refer to them by their attribute path `beamPackages.rebar3`:
> +BEAM builders are not registered at the top level, simply because they are not relevant to the vast majority of Nix users.
> +To use any of those builders into your environment, refer to them by their attribute path `beamPackages.rebar3`:

```suggestion
To use any of those builders into your environment, refer to them by their attribute path under `beamPackages`, e.g. `beamPackages.rebar3`:
```

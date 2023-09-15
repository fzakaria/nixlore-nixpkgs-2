From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] BEAM docs: recommend `nix-shell -p` and `shell.nix` instead of `nix-env`
Date: Fri, 15 Sep 2023 13:17:34 +0000
Message-ID: <255131.rc1327277166@nixpkgs.nixlore.dev>
In-Reply-To: <255131.rc1326215767@nixpkgs.nixlore.dev>
References: <255131@nixpkgs.nixlore.dev> <255131.rc1326215767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255131#discussion_r1327277166
X-GitHub-Login: pennae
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
> +To use any of those builders into your environment, refer to them by their attribute path under `beamPackages`, e.g. `beamPackages.rebar3`:
> +
> +Example: Ephemeral shell

not just markdown headings, but example blocks: https://github.com/NixOS/nixpkgs/blob/3b1f3712a415f6bf8352f3bb457973daa8bce91d/doc/stdenv/stdenv.chapter.md?plain=1#L477-L480

that way they'll appear in the list of examples.

From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Tue, 02 Mar 2021 03:24:12 +0000
Message-ID: <112477.rc585220023@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc585207276@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc585207276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r585220023
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
> @@ -56,11 +56,117 @@ Mix functions similarly to Rebar3, except we use `buildMix` instead of `buildReb
> [...]
> +      ExecReload = ''
> +        ${release}/bin/${release_name} restart
> +      '';
> +      Restart = "on-failure";
> +      RestartSec = 5;
> +      StartLimitBurst = 3;
> +      StartLimitInterval = 10;
> +      environment = {

Thanks!

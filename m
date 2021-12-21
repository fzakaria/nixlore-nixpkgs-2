From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add timetagger
Date: Tue, 21 Dec 2021 12:39:10 +0000
Message-ID: <151364.rc773101631@nixpkgs.nixlore.dev>
In-Reply-To: <151364.rc772664970@nixpkgs.nixlore.dev>
References: <151364@nixpkgs.nixlore.dev> <151364.rc772664970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151364#discussion_r773101631
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/timetagger.nix b/nixos/modules/services/web-apps/timetagger.nix
> @@ -0,0 +1,78 @@
> [...]
> +    services.timetagger = {
> +      enable = mkEnableOption ''
> +        Tag your time, get the insight
> +
> +        Note: This app does not do authentication.
> +        You must setup authentication yourself or run it in an environment where
> +        only allowed users have access.
> +      '';

Please see definition of `mkEnableOption` to better understand my suggestion here. If you render the NixOS manual and look at the generated options page this looks strange as is.

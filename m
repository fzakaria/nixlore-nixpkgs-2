From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zammad: 5.1.1 -> 5.3.1
Date: Mon, 20 Feb 2023 16:12:43 +0000
Message-ID: <217329.rc1112137540@nixpkgs.nixlore.dev>
In-Reply-To: <217329.patch.145984afa4a4@nixpkgs.nixlore.dev>
References: <217329@nixpkgs.nixlore.dev> <217329.patch.145984afa4a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217329#discussion_r1112137540
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/misc/zammad/default.nix b/pkgs/applications/networking/misc/zammad/default.nix
> @@ -30,9 +30,9 @@ let
> [...]
>  
>      postPatch = ''
> -      sed -i -e "s|ruby '2.7.4'|ruby '${ruby_2_7.version}'|" Gemfile
> -      sed -i -e "s|ruby 2.7.4p191|ruby ${ruby_2_7.version}|" Gemfile.lock
> -      sed -i -e "s|2.7.4|${ruby_2_7.version}|" .ruby-version
> +      sed -i -e "s|ruby '3.0.4'|ruby '${ruby_3_0.version}'|" Gemfile
> +      sed -i -e "s|ruby 3.0.4p208|ruby ${ruby_3_0.version}|" Gemfile.lock
> +      sed -i -e "s|3.0.4|${ruby_3_0.version}|" .ruby-version

Please use wildcard to match this.

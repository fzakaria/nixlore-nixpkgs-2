From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discourse: 2.6.3 -> 2.6.5, module fixes
Date: Fri, 16 Apr 2021 11:05:53 +0000
Message-ID: <119596.rc614754475@nixpkgs.nixlore.dev>
In-Reply-To: <119596@nixpkgs.nixlore.dev>
References: <119596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119596#discussion_r614754475
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/discourse/rubyEnv/Gemfile.lock b/pkgs/servers/web-apps/discourse/rubyEnv/Gemfile.lock
> @@ -430,7 +435,12 @@ GEM
> [...]
>  
>  PLATFORMS
> +  arm64-darwin-20
>    ruby
> +  x86_64-darwin-18
> +  x86_64-darwin-19
> +  x86_64-darwin-20
> +  x86_64-linux

Does this cause issues if the build platform is different than the target platform?

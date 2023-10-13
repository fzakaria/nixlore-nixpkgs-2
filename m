From: "massix" <massix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onedriver: init at 0.13.0-2
Date: Fri, 13 Oct 2023 08:32:26 +0000
Message-ID: <259753.rc1357952468@nixpkgs.nixlore.dev>
In-Reply-To: <259753.rc1357096906@nixpkgs.nixlore.dev>
References: <259753@nixpkgs.nixlore.dev> <259753.rc1357096906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259753#discussion_r1357952468
X-GitHub-Login: massix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/onedriver/default.nix b/pkgs/applications/networking/onedriver/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  version = "0.13.0-2";
> +
> +  src = fetchFromGitHub {
> +      owner = "jstaf";
> +      repo = "onedriver";
> +      rev = "v${version}";
> +      hash = "sha256-Bcjgmx9a4pTRhkzR3tbOB6InjvuH71qomv4t+nRNc+w=";
> +  };

I did the change as you suggested, but since I'm very new with nix, could you please tell me the reason why it's better to have those variables outside of the derivation? I'm thinking it may be to avoid them being overridable but I'm not sure..

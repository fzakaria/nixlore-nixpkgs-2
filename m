From: "heph2" <heph2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker: init at 0.15.1
Date: Thu, 21 Apr 2022 10:07:56 +0000
Message-ID: <169470.rc855014851@nixpkgs.nixlore.dev>
In-Reply-To: <169470.rc854509168@nixpkgs.nixlore.dev>
References: <169470@nixpkgs.nixlore.dev> <169470.rc854509168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169470#discussion_r855014851
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/woodpecker-cli/default.nix b/pkgs/development/tools/continuous-integration/woodpecker-cli/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    owner = "woodpecker-ci";
> +    repo = "woodpecker";
> +    rev = revision;
> +    sha256 = "sha256-ilywzKczcER7kO19X6vhn28HieeT7ZTSsoKyu802bS0=";
> +  };
> +
> +  buildPhase = ''
> +    make build-cli

Didn't know about subPackages :D That's solves all the issues

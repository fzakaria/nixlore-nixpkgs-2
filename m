From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hercules-ci-agent: init
Date: Thu, 06 Aug 2020 18:15:09 +0000
Message-ID: <94804.rc466598700@nixpkgs.nixlore.dev>
In-Reply-To: <94804.patch.346a1b0ec608@nixpkgs.nixlore.dev>
References: <94804@nixpkgs.nixlore.dev> <94804.patch.346a1b0ec608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94804#discussion_r466598700
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hercules-ci-agent/default.nix b/nixos/modules/services/continuous-integration/hercules-ci-agent/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +          else
> +            echo 1>&2 "WARNING: Not restarting agent because config is not valid at this time."
> +          fi
> +        else
> +          echo 1>&2 "Not restarting hercules-ci-agent despite config file update, because it is not already active."
> +        fi
> +      '';
> +    };

Can you explain a bit why this is necessary?

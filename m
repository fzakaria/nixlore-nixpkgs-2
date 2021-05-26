From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Wed, 26 May 2021 09:37:06 +0000
Message-ID: <124055.rc639562817@nixpkgs.nixlore.dev>
In-Reply-To: <124055.rc639461367@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.rc639461367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r639562817
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -0,0 +1,270 @@
> [...]
> +            Path to the UNIX domain-socket to communicate with <package>postgres</package>.
> +          '';
> +        };
> +      };
> +    };
> +
> +    server = {
> +      disableRegistration = mkOption {

I'm all for positivity as well and also disagree a bit with their naming (including the remark you've had) :)).

However I'm generally a fan of maintaining consistency with upstream if possible and given that we also have things like RFC42 now, this seems to be a general trend (note that I've decided against that here because I haven't found a nice way to transform the options into environment vars while properly securing secrets and there aren't too many options so I guess that's fine).

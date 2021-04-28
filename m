From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/self-deploy: init
Date: Wed, 28 Apr 2021 18:08:09 +0000
Message-ID: <120940.rc622421810@nixpkgs.nixlore.dev>
In-Reply-To: <120940.rc621850636@nixpkgs.nixlore.dev>
References: <120940@nixpkgs.nixlore.dev> <120940.rc621850636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120940#discussion_r622421810
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/self-deploy.nix b/nixos/modules/services/system/self-deploy.nix
> @@ -0,0 +1,174 @@
> [...]
> +
> +      description = ''
> +      Branch to track
> +
> +      You can also specify a revision or tag, too, if you want to pin this
> +      machine to a specific commit.
> +      '';
> +    };

I honestly don't feel it's necessary to deeply support the use-case of fetching a specific rev, seeing as the use for `self-deploy` is continuous deployment and a single revision isn't going to change in a way that requires regular redeployment. I'll change the wording of the description, but unless you can think of a compelling use-case for it I don't see myself implementing an alternate path just for this.

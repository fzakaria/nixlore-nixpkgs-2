From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] GitHub runners: configurable user, environment, and service overrides + multiple runners
Date: Sun, 18 Sep 2022 15:16:23 +0000
Message-ID: <176691.rc973736117@nixpkgs.nixlore.dev>
In-Reply-To: <176691.patch.0b67081ad824@nixpkgs.nixlore.dev>
References: <176691@nixpkgs.nixlore.dev> <176691.patch.0b67081ad824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176691#discussion_r973736117
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/github-runner/service.nix b/nixos/modules/services/continuous-integration/github-runner/service.nix
> @@ -181,9 +181,6 @@ with lib;
>        "${stateDir}/${currentConfigTokenFilename}"
>      ];
>  
> -    # By default, use a dynamically allocated user
> -    DynamicUser = true;
> -

Why do you want to remove `DynamicUser=`? Cause you think it's redundant anyway?

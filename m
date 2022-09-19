From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] GitHub runners: configurable user, environment, and service overrides + multiple runners
Date: Mon, 19 Sep 2022 08:05:52 +0000
Message-ID: <176691.rc973967493@nixpkgs.nixlore.dev>
In-Reply-To: <176691.rc973736117@nixpkgs.nixlore.dev>
References: <176691@nixpkgs.nixlore.dev> <176691.rc973736117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176691#discussion_r973967493
X-GitHub-Login: thomasjm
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

It's re-added conditionally at the bottom

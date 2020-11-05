From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: wrapAppsHook: unify wrapper generation Gapps/Python/Qt/...
Date: Thu, 05 Nov 2020 17:54:07 +0000
Message-ID: <102949.rc518247881@nixpkgs.nixlore.dev>
In-Reply-To: <102949.patch.647e8c579d7f@nixpkgs.nixlore.dev>
References: <102949@nixpkgs.nixlore.dev> <102949.patch.647e8c579d7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102949#discussion_r518247881
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/wrap-apps-hook/wrap-apps-hook.sh b/pkgs/build-support/setup-hooks/wrap-apps-hook/wrap-apps-hook.sh
> @@ -0,0 +1,79 @@
> +# shellcheck shell=bash
> +appsWrapperArgs=()

Do we want to use this variable, or something else? Originally I had `makeWrapperArgs`, but that will conflict with the current (rare) usage of `makeWrapperArgs` of Python packages.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapGAppsHook: use makeBinaryWrapper
Date: Mon, 14 Mar 2022 22:55:05 +0000
Message-ID: <164163.rc826444349@nixpkgs.nixlore.dev>
In-Reply-To: <164163@nixpkgs.nixlore.dev>
References: <164163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164163#discussion_r826444349
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -18,6 +18,7 @@ assertExecutable() {
>  # --set-default VAR VAL : like --set, but only adds VAR if not already set in
>  #                         the environment
>  # --unset       VAR     : remove VAR from the environment
> +# --chdir       DIR     : change working directory (use instead of --run "cd DIR")

Should we log a warning or error when this is done?

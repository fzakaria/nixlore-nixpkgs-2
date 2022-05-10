From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] make{,Binary}Wrapper: some cleanups
Date: Tue, 10 May 2022 20:05:21 +0000
Message-ID: <172366.rc869636523@nixpkgs.nixlore.dev>
In-Reply-To: <172366.rc869588276@nixpkgs.nixlore.dev>
References: <172366@nixpkgs.nixlore.dev> <172366.rc869588276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172366#discussion_r869636523
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper/make-binary-wrapper.sh b/pkgs/build-support/setup-hooks/make-binary-wrapper/make-binary-wrapper.sh
> @@ -15,17 +15,17 @@ assertExecutable() {
> [...]
> -#                         environment
> +# --set         VAR VAL : add VAR with value VAL to the executable's environment
>  # --set-default VAR VAL : like --set, but only adds VAR if not already set in
>  #                         the environment
>  # --unset       VAR     : remove VAR from the environment
>  # --chdir       DIR     : change working directory (use instead of --run "cd DIR")
>  # --add-flags   FLAGS   : add FLAGS to invocation of executable
> +# TODO(@ncfavier): --append-flags

> Where are you thinking this will appear? Are those comments parsed by anything?

I am almost sure it is parsed by the help itself. Let me see if I remember how to invoke it.

From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_setuptoolsCheckPhase:_allow_providing_arguments?= =?utf-8?q?_via_setuptoolsCheckFl=E2=80=A6?=
Date: Sun, 01 Nov 2020 13:17:34 +0000
Message-ID: <102348.rc515621329@nixpkgs.nixlore.dev>
In-Reply-To: <102348.rc515621170@nixpkgs.nixlore.dev>
References: <102348@nixpkgs.nixlore.dev> <102348.rc515621170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102348#discussion_r515621329
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/setuptools-check-hook.sh b/pkgs/development/interpreters/python/hooks/setuptools-check-hook.sh
> @@ -6,7 +6,7 @@ setuptoolsCheckPhase() {
>      runHook preCheck
>  
>      cp -f @setuppy@ nix_run_setup
> -    @pythonCheckInterpreter@ nix_run_setup test
> +    @pythonCheckInterpreter@ nix_run_setup test "${setuptoolsCheckFlagsArray[@]}"

There is a `### Setup hooks` in `python.section.md`. Probably good to mention it there.

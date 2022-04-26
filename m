From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] setuptoolsDepsVersionHook: init
Date: Tue, 26 Apr 2022 00:15:35 +0000
Message-ID: <170346.rc858118518@nixpkgs.nixlore.dev>
In-Reply-To: <170346@nixpkgs.nixlore.dev>
References: <170346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170346#discussion_r858118518
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/fix-python-deps.sh b/pkgs/development/interpreters/python/hooks/fix-python-deps.sh
> @@ -0,0 +1,76 @@
> [...]
> +}
> +
> +fixPythonDepsHook() {
> +    relaxPythonDepsHook
> +    unlockPythonDepsHook
> +    removePythonDepsHook
> +
> +    if (( "${NIX_DEBUG:-0}" >= 1 )); then

```suggestion
    if (( "${NIX_DEBUG:-0}" >= 7 )); then
```
Or are the other python hooks like this?

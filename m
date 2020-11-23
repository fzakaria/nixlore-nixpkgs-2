From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcoredbg: init at 1.2.0-825
Date: Mon, 23 Nov 2020 21:29:33 +0000
Message-ID: <103940.rc529008368@nixpkgs.nixlore.dev>
In-Reply-To: <103940@nixpkgs.nixlore.dev>
References: <103940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103940#discussion_r529008368
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/netcoredbg/create_deps.sh b/pkgs/development/tools/misc/netcoredbg/create_deps.sh
> @@ -0,0 +1,34 @@
> [...]
> +#! nix-shell -p python3 dotnet-sdk_3 -i bash
> +
> +# Run this script to generate deps.nix
> +# ./create_deps.sh /path/to/netcoredbg/source/checkout
> +
> +SCRIPTDIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"
> +
> +if [ -d "$1" ]; then

```suggestion
if [[ -d $1 ]]; then
```

From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: allow fetching dependencies at compile time
Date: Tue, 15 Mar 2022 02:46:46 +0000
Message-ID: <162548.rc826534385@nixpkgs.nixlore.dev>
In-Reply-To: <162548.patch.bfe6e8baa318@nixpkgs.nixlore.dev>
References: <162548@nixpkgs.nixlore.dev> <162548.patch.bfe6e8baa318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162548#discussion_r826534385
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-validate-lockfile.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-validate-lockfile.sh
> @@ -0,0 +1,70 @@
> [...]
> +    if (( "${#lockfileErrors[@]}" > 0 )); then
> +        echo "Attempted to fetch unstable NuGet dependency version(s):"
> +
> +        for error in "${lockfileErrors[@]}"; do
> +            echo "  ${error}"
> +        done
> +
> +        echo "This project uses unstable version range(s) for it's Nuget dependencies, which we cannot deterministically fetch."

`it's` -> `its`

From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcoredbg: init at 1.2.0-825
Date: Fri, 04 Jun 2021 20:57:57 +0000
Message-ID: <103940.rc645845814@nixpkgs.nixlore.dev>
In-Reply-To: <103940.rc529008834@nixpkgs.nixlore.dev>
References: <103940@nixpkgs.nixlore.dev> <103940.rc529008834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103940#discussion_r645845814
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/netcoredbg/default.nix b/pkgs/development/tools/misc/netcoredbg/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +    pushd src
> +    nuget sources Disable -Name "nuget.org"
> +    dotnet restore --source ${nugetSource}/lib debug/netcoredbg/SymbolReader.csproj
> +    popd
> +
> +    pushd src/debug/netcoredbg
> +    dotnet build --no-restore -c Release SymbolReader.csproj
> +    popd

GitHub's UI is presenting this strangely and I can't tell what the proposed change here is.

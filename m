From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zigHook: init
Date: Wed, 19 Jul 2023 01:49:58 +0000
Message-ID: <242397.rc1267449331@nixpkgs.nixlore.dev>
In-Reply-To: <242397.rc1261217125@nixpkgs.nixlore.dev>
References: <242397@nixpkgs.nixlore.dev> <242397.rc1261217125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242397#discussion_r1267449331
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/setup-hook.sh b/pkgs/development/compilers/zig/setup-hook.sh
> @@ -0,0 +1,74 @@
> [...]
> +
> +    local zigDefaultBuildFlags="-Drelease-safe -Dcpu=baseline"
> +
> +    zigBuildFlags="$zigDefaultBuildFlags $zigBuildFlags"
> +
> +    echo "zig build flags: $zigBuildFlags ${zigBuildFlagsArray[@]}"
> +
> +    zig build $zigBuildFlags "${zigBuildFlagsArray[@]}"

Well, it worked, however I preferred the traditional approach, because it escapes the quotes and whitespaces

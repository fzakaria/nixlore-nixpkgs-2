From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localsend: 1.11.1 -> 1.12.0, build from source
Date: Wed, 22 Nov 2023 14:46:01 +0000
Message-ID: <259901.rc1402176338@nixpkgs.nixlore.dev>
In-Reply-To: <259901.rc1402167775@nixpkgs.nixlore.dev>
References: <259901@nixpkgs.nixlore.dev> <259901.rc1402167775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259901#discussion_r1402176338
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/localsend/update.sh b/pkgs/applications/networking/localsend/update.sh
> @@ -16,10 +16,6 @@ fi
>  
>  sed -i "s/version = \".*\"/version = \"${latestVersion}\"/" "$ROOT/default.nix"
>  
> -LINUX_x64_URL="https://github.com/localsend/localsend/releases/download/v${latestVersion}/LocalSend-${latestVersion}-linux-x86-64.AppImage"

If so, we should also add `passthru.updateScript = ./update.sh;`

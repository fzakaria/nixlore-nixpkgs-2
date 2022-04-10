From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pomodoro: init at 0.1.0
Date: Sun, 10 Apr 2022 19:15:45 +0000
Message-ID: <167569.rc846829533@nixpkgs.nixlore.dev>
In-Reply-To: <167569.rc846683558@nixpkgs.nixlore.dev>
References: <167569@nixpkgs.nixlore.dev> <167569.rc846683558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167569#discussion_r846829533
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pomodoro/default.nix b/pkgs/applications/misc/pomodoro/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  cargoSha256 = "0nwf2f6xywirz70kr5xxly5rbp493idfsv8y7bqgnwrp9y63v2q8";
> +
> +  postPatch = ''
> +    substituteInPlace src/main.rs --replace \
> +      'Usage pomodoro work_duration pause_duration' \
> +      'Usage: pomodoro work_duration_minutes pause_duration_minutes'
> +  '';

Fair point. Removed the patch.

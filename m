From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update libjxl dependencies, fix static compilation
Date: Sun, 26 Jun 2022 00:16:40 +0000
Message-ID: <179102.rc906737777@nixpkgs.nixlore.dev>
In-Reply-To: <179102.rc906728766@nixpkgs.nixlore.dev>
References: <179102@nixpkgs.nixlore.dev> <179102.rc906728766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179102#discussion_r906737777
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libwebp/default.nix b/pkgs/development/libraries/libwebp/default.nix
> @@ -21,13 +21,13 @@ in
> [...]
>      owner  = "webmproject";
>      repo   = pname;
>      rev    = "v${version}";
> -    hash   = "sha256-KrvB5d3KNmujbfekWaevz2JZrWtK3PjEG9NEzRBYIDw=";
> +    hash   = "sha256-WF2HZPS7mbotk+d1oLM/JC5l/FWfkrk+T3Z6EW9oYEI=";
>    };
>  
>    prePatch = "patchShebangs .";

It seems it could be completely removed

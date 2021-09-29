From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pamixer: 1.4 -> unstable-2021-03-29
Date: Wed, 29 Sep 2021 20:36:40 +0000
Message-ID: <139961.rc718865634@nixpkgs.nixlore.dev>
In-Reply-To: <139961.patch.4c2579ed946e@nixpkgs.nixlore.dev>
References: <139961@nixpkgs.nixlore.dev> <139961.patch.4c2579ed946e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139961#discussion_r718865634
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pamixer/default.nix b/pkgs/applications/audio/pamixer/default.nix
> @@ -1,20 +1,31 @@
> [...]
> +  version = "unstable-2021-03-29";
>  
>    src = fetchFromGitHub {
>      owner = "cdemoulins";
>      repo = "pamixer";
> -    rev = version;
> -    sha256 = "1i14550n8paijwwnhksv5izgfqm3s5q2773bdfp6vyqybkll55f7";
> +    rev = "4ea2594cb8c605dccd00a381ba19680eba368e94";

https://github.com/cdemoulins/pamixer/commit/4ea2594cb8c605dccd00a381ba19680eba368e94

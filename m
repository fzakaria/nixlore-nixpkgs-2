From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tenacity: unstable-2022-06-30 -> 1.3-beta2
Date: Sun, 09 Apr 2023 01:02:58 +0000
Message-ID: <225261.rc1161176278@nixpkgs.nixlore.dev>
In-Reply-To: <225261.rc1161145198@nixpkgs.nixlore.dev>
References: <225261@nixpkgs.nixlore.dev> <225261.rc1161145198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225261#discussion_r1161176278
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tenacity/default.nix b/pkgs/applications/audio/tenacity/default.nix
> @@ -49,32 +49,27 @@
> [...]
> -  src = fetchFromGitHub {
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
>      owner = "tenacityteam";
>      repo = pname;
> -    rev = "91f8b4340b159af551fff94a284c6b0f704a7932";
> -    sha256 = "sha256-4VWckXzqo2xspw9eUloDvjxQYbsHn6ghEDw+hYqJcCE=";
> +    rev = version;

thanks very much for this! done and pushed

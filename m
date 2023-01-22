From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 3.6.4 -> 3.6.6
Date: Sun, 22 Jan 2023 00:43:07 +0000
Message-ID: <212004.rc1083373437@nixpkgs.nixlore.dev>
In-Reply-To: <212004.rc1083365837@nixpkgs.nixlore.dev>
References: <212004@nixpkgs.nixlore.dev> <212004.rc1083365837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212004#discussion_r1083373437
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nextcloud-client/default.nix b/pkgs/applications/networking/nextcloud-client/default.nix
> @@ -26,15 +26,15 @@
> [...]
>    outputs = [ "out" "dev" ];
>  
>    src = fetchFromGitHub {
>      owner = "nextcloud";
>      repo = "desktop";
>      rev = "v${version}";
> -    sha256 = "sha256-ZtDgm9xlBQflVXsxjt4bFmRby6ni0wjaGYaoiEWH9Q0=";
> +    sha256 = "sha256-P3LSgrcMZZM0OY3yQz8t3Cf5spJJTB+JTIpoT9U3+xc=";

I still prefer sha256 personally, I think some tools like nixpkgs-update don't support updating `hash` yet. https://github.com/ryantm/nixpkgs-update/issues/271 I am not sure if it has been fixed already.

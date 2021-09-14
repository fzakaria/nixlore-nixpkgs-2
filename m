From: "j-hui" <j-hui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viddy: init at 0.2.1
Date: Tue, 14 Sep 2021 17:52:59 +0000
Message-ID: <137833.rc708502891@nixpkgs.nixlore.dev>
In-Reply-To: <137833.rc708438304@nixpkgs.nixlore.dev>
References: <137833@nixpkgs.nixlore.dev> <137833.rc708438304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137833#discussion_r708502891
X-GitHub-Login: j-hui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/viddy/default.nix b/pkgs/tools/misc/viddy/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +let
> +  pname = "viddy";
> +  owner = "sachaos";
> +  version = "0.2.1";
> +in
> +buildGoModule {
> +  name = pname;
> +  inherit version;

Thanks for the suggestion! I changed the let-binding to just `name`, and am now inheriting both directly

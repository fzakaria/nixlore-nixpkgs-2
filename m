From: "sochotnicky" <sochotnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tremotesf: init at 2.4.0
Date: Sat, 20 May 2023 06:59:45 +0000
Message-ID: <232488.rc1199570712@nixpkgs.nixlore.dev>
In-Reply-To: <232488.rc1197571010@nixpkgs.nixlore.dev>
References: <232488@nixpkgs.nixlore.dev> <232488.rc1197571010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232488#discussion_r1199570712
X-GitHub-Login: sochotnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/tremotesf/default.nix b/pkgs/applications/networking/p2p/tremotesf/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, wrapQtAppsHook
> +}:
> +
> +mkDerivation rec {
> +  pname = "tremotesf";
> +  version = "2.3.0";
> +
> +  doCheck = true;

> Just a few nitpicks but overall quite a good PR heart

Thank you for the review and the suggestions. I know this can be a thankless task

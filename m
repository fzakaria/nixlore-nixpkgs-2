From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add headphones-toolbox to nixpkgs
Date: Fri, 08 Sep 2023 23:19:03 +0000
Message-ID: <253680.rc1320418922@nixpkgs.nixlore.dev>
In-Reply-To: <253680.rc1319000111@nixpkgs.nixlore.dev>
References: <253680@nixpkgs.nixlore.dev> <253680.rc1319000111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253680#discussion_r1320418922
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headphones-toolbox/package.nix b/pkgs/by-name/he/headphones-toolbox/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A UI for configuring Ploopy Headphones";
> +    homepage = "https://github.com/george-norton/headphones-toolbox";
> +    maintainers = with maintainers; [ knarkzel nyanbinary ];

I mean in `maintainers/maintainer-list.nix`. This PR clearly did not pass that check with a big red X.

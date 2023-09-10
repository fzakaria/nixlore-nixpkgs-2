From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airscan: init at 0.3
Date: Sun, 10 Sep 2023 11:00:34 +0000
Message-ID: <254368.rc1320746931@nixpkgs.nixlore.dev>
In-Reply-To: <254368.rc1320740713@nixpkgs.nixlore.dev>
References: <254368@nixpkgs.nixlore.dev> <254368.rc1320740713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254368#discussion_r1320746931
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/airscan/package.nix b/pkgs/by-name/ai/airscan/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "airscan";
> +  version = "0.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "stapelberg";
> +    repo = pname;

If you want to change everyone's opinion on this, at least link a discussion with some more information about how this new consensus was reached.

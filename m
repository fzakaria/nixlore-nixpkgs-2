From: "icewind1991" <icewind1991@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fanctl: init at 0.6.4
Date: Fri, 27 Jan 2023 12:43:33 +0000
Message-ID: <198350.rc1088920710@nixpkgs.nixlore.dev>
In-Reply-To: <198350.rc1088818194@nixpkgs.nixlore.dev>
References: <198350@nixpkgs.nixlore.dev> <198350.rc1088818194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198350#discussion_r1088920710
X-GitHub-Login: icewind1991
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fanctl/default.nix b/pkgs/os-specific/linux/fanctl/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  version = "0.6.4";
> +  pname = "fanctl";
> +
> +  src = fetchFromGitLab {
> +    owner = "mcoffin";
> +    repo = pname;
> +    rev = "fbb440c520630dff57a8d9923fc0c70ea549caa5";

fixed

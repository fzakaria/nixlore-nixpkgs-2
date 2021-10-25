From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerd-font-patcher: init at 2.1.0
Date: Mon, 25 Oct 2021 20:08:35 +0000
Message-ID: <142695.rc735923214@nixpkgs.nixlore.dev>
In-Reply-To: <142695.rc735371954@nixpkgs.nixlore.dev>
References: <142695@nixpkgs.nixlore.dev> <142695.rc735371954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142695#discussion_r735923214
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nerd-font-patcher/default.nix b/pkgs/applications/misc/nerd-font-patcher/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  # The size of the nerd fonts repository is bigger than 2GB, because it
> +  # contains a lot of fonts and the patcher.
> +  # until https://github.com/ryanoasis/nerd-fonts/issues/484 is not fixed,
> +  # we download the patcher from an alternative repository
> +  src = fetchFromGitHub {
> +    repo = "nerd-fonts-patcher";
> +    owner = "betaboon";

thanks

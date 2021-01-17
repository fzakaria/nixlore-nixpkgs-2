From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starspace: init at 8aee0a950aa607c023e5c91cff518bec335b5df5
Date: Sun, 17 Jan 2021 17:30:12 +0000
Message-ID: <109651.rc559212495@nixpkgs.nixlore.dev>
In-Reply-To: <109651.rc559211526@nixpkgs.nixlore.dev>
References: <109651@nixpkgs.nixlore.dev> <109651.rc559211526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109651#discussion_r559212495
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/starspace/default.nix b/pkgs/applications/science/machine-learning/starspace/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "starspace";
> +  version = "8aee0a950aa607c023e5c91cff518bec335b5df5";
> +
> +  src = fetchFromGitHub {
> +    owner = "facebookresearch";
> +    repo = "starspace";
> +    rev = version;

Applied in https://github.com/NixOS/nixpkgs/pull/109651/commits/f6b9aa723fcf68ccd270b5278ceeacd3e431afc3

From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-edit: init at unstable-2022-05-05
Date: Sat, 03 Dec 2022 04:56:33 +0000
Message-ID: <203920.rc1038714186@nixpkgs.nixlore.dev>
In-Reply-To: <203920.rc1038649759@nixpkgs.nixlore.dev>
References: <203920@nixpkgs.nixlore.dev> <203920.rc1038649759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203920#discussion_r1038714186
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-edit/default.nix b/pkgs/shells/zsh/zsh-edit/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "zsh-edit";
> +  version = "unstable-2022-05-05";
> +
> +  src = fetchFromGitHub {
> +    owner = "marlonrichert";
> +    repo = "zsh-edit";

sorry, I thought there was some desire to keep these configs DRY.

also, should we not push to exact context linked strings replaced, or since they are largely unchanging it does not matter?

EDIT: also also, I did approve the change, is this not a valid improvement?

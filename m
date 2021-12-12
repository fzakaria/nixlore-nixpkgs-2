From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] llama: init at 1.0.1
Date: Sun, 12 Dec 2021 22:17:49 +0000
Message-ID: <150472.rc767335920@nixpkgs.nixlore.dev>
In-Reply-To: <150472.r829676534@nixpkgs.nixlore.dev>
References: <150472@nixpkgs.nixlore.dev> <150472.r829676534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150472#discussion_r767335920
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/llama/default.nix b/pkgs/applications/misc/llama/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "antonmedv";
> +    repo = "llama";
> +    rev = "v${version}";
> +    sha256 = "z1UpU8y4xK+BgKBUbzVcJwIutVkJw+8CGhQgevIdSTo=";
> +  };
> +
> +  meta = with lib; {

Missing maintainer and license

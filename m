From: "twitchyliquid64" <twitchyliquid64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sov: init at 0.63
Date: Tue, 10 May 2022 18:15:09 +0000
Message-ID: <170459.rc869548003@nixpkgs.nixlore.dev>
In-Reply-To: <170459.rc867267877@nixpkgs.nixlore.dev>
References: <170459@nixpkgs.nixlore.dev> <170459.rc867267877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170459#discussion_r869548003
X-GitHub-Login: twitchyliquid64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/sov/default.nix b/pkgs/tools/wayland/sov/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "sov";
> +  version = "unstable-2022-04-26";
> +
> +  src = fetchFromGitHub {
> +    owner = "milgra";
> +    repo = "sov";
> +    rev = "5bed5299396eb5bb334fda83b8b84301ffa8ae51";

Nope, that was released after I made this PR. Updated!

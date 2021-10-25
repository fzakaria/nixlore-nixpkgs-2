From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpptoml: init at 0.4.0
Date: Mon, 25 Oct 2021 08:17:12 +0000
Message-ID: <142830.rc735360986@nixpkgs.nixlore.dev>
In-Reply-To: <142830.patch.43917084766a@nixpkgs.nixlore.dev>
References: <142830@nixpkgs.nixlore.dev> <142830.patch.43917084766a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142830#discussion_r735360986
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cpptoml/default.nix b/pkgs/development/libraries/cpptoml/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "0.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner  = "skystrife";
> +    repo   = "cpptoml";
> +    rev    = "master";
> +    sha256 = "0zlgdlk9nsskmr8xc2ajm6mn1x5wz82ssx9w88s02icz71mcihrx";
> +  };

Please format the `default.nix` file with `nixpkgs-fmt`.

Also please track specific commit (for example `fededad7169e538ca47e11a9ee9251bc361a9a65`) and not `master`.

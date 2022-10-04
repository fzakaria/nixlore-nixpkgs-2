From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ihp-new: init at 0.20.0
Date: Tue, 04 Oct 2022 06:16:14 +0000
Message-ID: <189561.rc986469986@nixpkgs.nixlore.dev>
In-Reply-To: <189561.rc986169188@nixpkgs.nixlore.dev>
References: <189561@nixpkgs.nixlore.dev> <189561.rc986169188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189561#discussion_r986469986
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/ihp-new/default.nix b/pkgs/development/web/ihp-new/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "ihp-new";
> +  version = "0.20.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "digitallyinduced";
> +    repo = "ihp";
> +    rev = "v${version}";
> +    sha256 = "sha256-jcuY1bZfpLpJYhh3UQCBEF856O8AT/R6hQjy2cYJhEw";

Fixed 👍

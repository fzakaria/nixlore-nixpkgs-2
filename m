From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] piglit: init at unstable-2020-10-28
Date: Wed, 28 Oct 2020 16:00:17 +0000
Message-ID: <101941.rc513564617@nixpkgs.nixlore.dev>
In-Reply-To: <101941.rc513541226@nixpkgs.nixlore.dev>
References: <101941@nixpkgs.nixlore.dev> <101941.rc513541226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101941#discussion_r513564617
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/piglit/default.nix b/pkgs/tools/graphics/piglit/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +, libxkbcommon
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "piglit";
> +  version = "unstable-2020-10-28";
> +
> +  src = fetchgit {

whoops, thanks for your review!

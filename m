From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] added gazou package
Date: Sat, 19 Aug 2023 06:36:29 +0000
Message-ID: <250029.rc1299133661@nixpkgs.nixlore.dev>
In-Reply-To: <250029.r1585582241@nixpkgs.nixlore.dev>
References: <250029@nixpkgs.nixlore.dev> <250029.r1585582241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250029#discussion_r1299133661
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gazou/default.nix b/pkgs/development/tools/gazou/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "gazou";
> +  version = "0.001-2023-08-18";
> +
> +  src = fetchFromGitHub {
> +    owner = "kamui-fin";
> +    repo = "gazou";
> +    rev = "2114963698c94ec7e8f9023f8b6dbfa8437337de";

Please use use `refs/tags/v0.2.1` here to match the version associated commit

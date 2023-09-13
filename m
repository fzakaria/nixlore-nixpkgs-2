From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexbinhex: init at 1.1
Date: Wed, 13 Sep 2023 14:11:06 +0000
Message-ID: <245844.rc1324579512@nixpkgs.nixlore.dev>
In-Reply-To: <245844.rc1324253931@nixpkgs.nixlore.dev>
References: <245844@nixpkgs.nixlore.dev> <245844.rc1324253931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245844#discussion_r1324579512
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hexbinhex/default.nix b/pkgs/tools/misc/hexbinhex/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "hexbinhex";
> +  version = "1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "dj-on-github";
> +    repo = "${pname}";

I have changed it to what you suggested.

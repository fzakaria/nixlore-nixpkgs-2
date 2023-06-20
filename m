From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sensible-utils: init at 0.0.18
Date: Tue, 20 Jun 2023 10:39:32 +0000
Message-ID: <237715.rc1235076833@nixpkgs.nixlore.dev>
In-Reply-To: <237715.rc1235014089@nixpkgs.nixlore.dev>
References: <237715@nixpkgs.nixlore.dev> <237715.rc1235014089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237715#discussion_r1235076833
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sensible-utils/default.nix b/pkgs/tools/misc/sensible-utils/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pname = "sensible-utils";
> +  version = "0.0.18";
> +in
> +stdenv.mkDerivation rec {
> +  inherit pname version;
> +
> +  # https://salsa.debian.org/debian/sensible-utils
> +  src = fetchgit {

Ah, you can enter the "domain". Thank you!

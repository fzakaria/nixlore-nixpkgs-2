From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldid: init at 2.1.5
Date: Fri, 25 Nov 2022 17:30:49 +0000
Message-ID: <195467.rc1032621061@nixpkgs.nixlore.dev>
In-Reply-To: <195467.rc1032601964@nixpkgs.nixlore.dev>
References: <195467@nixpkgs.nixlore.dev> <195467.rc1032601964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195467#discussion_r1032621061
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ldid/default.nix b/pkgs/development/tools/ldid/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "ldid";
> +  version = "2.1.5";
> +
> +  src = fetchgit {
> +    url = "git://git.saurik.com/ldid.git";

https://git.saurik.com seems to be using TLS 1.1, which still works on Safari. git://git.saurik.com/ldid.git should be unaffected though.

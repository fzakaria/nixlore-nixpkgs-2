From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Thu, 30 Dec 2021 17:12:10 +0000
Message-ID: <152626.rc776808295@nixpkgs.nixlore.dev>
In-Reply-To: <152626.rc776665826@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev> <152626.rc776665826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626#discussion_r776808295
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/cockroachdb/default.nix b/pkgs/servers/sql/cockroachdb/default.nix
> @@ -1,70 +1,24 @@
> [...]
> -  goPackagePath = "github.com/cockroachdb/cockroach";
> -
> -  src = fetchurl {
> -    url = "https://binaries.cockroachdb.com/cockroach-v${version}.src.tgz";
> -    sha256 = "0mm3hfr778c7djza8gr1clwa8wca4d3ldh9hlg80avw4x664y5zi";
> +# https://www.cockroachlabs.com/docs/releases/release-support-policy.html
> +
> +self: {

I honestly just copy / pasted from the other PR. I'm sure things can be cleaned up / done differently.

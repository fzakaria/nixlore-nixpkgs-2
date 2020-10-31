From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ndn-cxx: 0.6.3 -> 0.7.1
Date: Sat, 31 Oct 2020 17:14:53 +0000
Message-ID: <102248.rc515518074@nixpkgs.nixlore.dev>
In-Reply-To: <102248.patch.79a006b35246@nixpkgs.nixlore.dev>
References: <102248@nixpkgs.nixlore.dev> <102248.patch.79a006b35246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102248#discussion_r515518074
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ndn-cxx/default.nix b/pkgs/development/libraries/ndn-cxx/default.nix
> @@ -1,24 +1,36 @@
> [...]
> +  version = "0.7.1";
> +
>    src = fetchFromGitHub {
>      owner = "named-data";
>      repo = "ndn-cxx";
> -    rev = "a3bf4319ed483a4a6fe2c96b79ec4491d7217f00";
> -    sha256 = "076jhrjigisqz5n8dgxwd5fhimg69zhm834m7w9yvf9afgzrr50h";
> +    rev = "${pname}-${version}";

Isn't that $name or was that combined with ``_``?

From: "t-chab" <t-chab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stylish: init at unstable-2022-12-05
Date: Thu, 29 Dec 2022 13:33:27 +0000
Message-ID: <208224.rc1058955806@nixpkgs.nixlore.dev>
In-Reply-To: <208224.rc1058931669@nixpkgs.nixlore.dev>
References: <208224@nixpkgs.nixlore.dev> <208224.rc1058931669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208224#discussion_r1058955806
X-GitHub-Login: t-chab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/stylish/default.nix b/pkgs/applications/misc/stylish/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "stylish";
> +  version = "0.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "thevinter";
> +    repo = "styli.sh";
> +    rev = "d595412a949c6cdc7e151ae0cf929aa1958aa7f1";

I did not find any tags [on the upstream repository](https://github.com/thevinter/styli.sh/tags)

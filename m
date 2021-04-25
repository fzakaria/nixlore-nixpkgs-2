From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inav-blackbox-tools: init at 2021-04-22
Date: Sun, 25 Apr 2021 09:36:56 +0000
Message-ID: <120573.rc619784703@nixpkgs.nixlore.dev>
In-Reply-To: <120573.patch.580e83525b71@nixpkgs.nixlore.dev>
References: <120573@nixpkgs.nixlore.dev> <120573.patch.580e83525b71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120573#discussion_r619784703
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/inav-blackbox-tools/default.nix b/pkgs/tools/misc/inav-blackbox-tools/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "inav-blackbox-tools";
> +  version = "2021-04-22";
> +
> +  src = fetchFromGitHub {
> +    owner = "iNavFlight";
> +    repo = "blackbox-tools";
> +    rev = "0109e2fb9b44d593e60bca4cef4098d83c55c373";

Any particular reason for this rev vs. taking the last stable v0.4.5?

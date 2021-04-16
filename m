From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: fix systemd unit
Date: Fri, 16 Apr 2021 16:23:22 +0000
Message-ID: <119632.rc614968822@nixpkgs.nixlore.dev>
In-Reply-To: <119632.patch.dfb0999f7355@nixpkgs.nixlore.dev>
References: <119632@nixpkgs.nixlore.dev> <119632.patch.dfb0999f7355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119632#discussion_r614968822
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/yubikey-agent/default.nix b/pkgs/tools/security/yubikey-agent/default.nix
> @@ -7,8 +7,8 @@ buildGoModule rec {
>    src = fetchFromGitHub {
>      owner = "FiloSottile";
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "07gix5wrakn4z846zhvl66lzwx58djrfnn6m8v7vc69l9jr3kihr";
> +    rev = "8cadc13d107757f8084d9d2b93ea64ff0c1748e8";

This needs a change of the version to unstable-XXXX-XX-XX.

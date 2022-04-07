From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonobuoy: 0.56.3 -> 0.56.4
Date: Thu, 07 Apr 2022 05:52:58 +0000
Message-ID: <167601.rc844712651@nixpkgs.nixlore.dev>
In-Reply-To: <167601.patch.28e49faa631c@nixpkgs.nixlore.dev>
References: <167601@nixpkgs.nixlore.dev> <167601.patch.28e49faa631c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167601#discussion_r844712651
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/sonobuoy/default.nix b/pkgs/applications/networking/cluster/sonobuoy/default.nix
> @@ -5,7 +5,7 @@ let rev = "1005bee8fff1b8daa30ddbcca717d03384630a71";
>  in
>  buildGoModule rec {
>    pname = "sonobuoy";
> -  version = "0.56.3"; # Do not forget to update `rev` above

The rev above needs to be changed as well.

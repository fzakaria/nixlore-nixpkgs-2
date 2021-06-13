From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micropython: 1.13 -> 1.15
Date: Sun, 13 Jun 2021 09:00:21 +0000
Message-ID: <125952.rc650494112@nixpkgs.nixlore.dev>
In-Reply-To: <125952.rc647534497@nixpkgs.nixlore.dev>
References: <125952@nixpkgs.nixlore.dev> <125952.rc647534497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125952#discussion_r650494112
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/micropython/default.nix b/pkgs/development/interpreters/micropython/default.nix
> @@ -1,15 +1,12 @@
> [...]
> -    owner  = "micropython";
> -    repo   = "micropython";
> -    rev    = "v${version}";
> -    sha256 = "0m9g6isys4pnlnkdmrw7lxaxdrjn02j481wz5x5cdrmrbi4zi17z";
> -    fetchSubmodules = true;
> +  version = "1.15";
> +
> +  src = fetchurl {

+1 for keeping `fetchFromGitHub`

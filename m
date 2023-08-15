From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gickup: init at 0.10.17
Date: Tue, 15 Aug 2023 02:47:24 +0000
Message-ID: <249240.rc1294134836@nixpkgs.nixlore.dev>
In-Reply-To: <249240.patch.164b8d48da8e@nixpkgs.nixlore.dev>
References: <249240@nixpkgs.nixlore.dev> <249240.patch.164b8d48da8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249240#discussion_r1294134836
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/gickup/default.nix b/pkgs/tools/backup/gickup/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "gickup";
> +  version = "0.10.17";
> +
> +  src = fetchFromGitHub {
> +    owner = "cooperspencer";
> +    repo = "gickup";
> +    rev = "v${version}";
> +    sha256 = "sha256-tiQmb7bBWb99k23lS+d+YR14y4YeYPWqccl/2DLv7Dk=";

use hash and vendorHash

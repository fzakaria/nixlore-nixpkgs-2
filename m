From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bwa-mem2: init at version 2.2.1
Date: Fri, 18 Aug 2023 15:18:54 +0000
Message-ID: <248172.rc1298575548@nixpkgs.nixlore.dev>
In-Reply-To: <248172.rc1295504858@nixpkgs.nixlore.dev>
References: <248172@nixpkgs.nixlore.dev> <248172.rc1295504858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248172#discussion_r1298575548
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bwa-mem2/default.nix b/pkgs/applications/science/biology/bwa-mem2/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "bwa-mem2";
> +  version = "v2.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "bwa-mem2";
> +    repo = "bwa-mem2";
> +    rev = "cf4306a47dac35e7e79a9e75398a35f33900cfd0";

Since it has been over two years since the release, I think we can package HEAD as `unstable-2023-03-19`.

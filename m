From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Sun, 26 Mar 2023 12:54:53 +0000
Message-ID: <153072.rc1148549007@nixpkgs.nixlore.dev>
In-Reply-To: <153072.patch.63686e66b744@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev> <153072.patch.63686e66b744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#discussion_r1148549007
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/nomachine/default.nix b/pkgs/tools/admin/nomachine/default.nix
> @@ -0,0 +1,240 @@
> [...]
> +  versionBuild_x86_64 = "1";
> +  versionBuild_i686 = "1";
> +in
> +stdenv.mkDerivation rec {
> +  pname = "nomachine";
> +  version = "${versionMajor}.${versionMinor}";
> +
> +  src =

You can use an attrset to map the system to the fetchurl parameters

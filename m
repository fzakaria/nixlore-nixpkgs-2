From: "simonkampe" <simonkampe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igh-ethercat: init at 1.5
Date: Thu, 19 Jan 2023 08:06:43 +0000
Message-ID: <196556.rc1080920818@nixpkgs.nixlore.dev>
In-Reply-To: <196556.rc1073546292@nixpkgs.nixlore.dev>
References: <196556@nixpkgs.nixlore.dev> <196556.rc1073546292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196556#discussion_r1080920818
X-GitHub-Login: simonkampe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/igh-ethercat-master/default.nix b/pkgs/os-specific/linux/igh-ethercat-master/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "igh-ethercat-master";
> +  version = "1.5.2-20221102-${kernel.modDirVersion}";
> +
> +  src = fetchFromGitLab {
> +    owner = "etherlab.org";
> +    repo = "ethercat";
> +    rev = "2e2cef6131895336f87c57c18fe78ae01a90d3de";

Agreed, fixed.

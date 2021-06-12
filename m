From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Adopt some chiptune (gnidorah's) packages
Date: Sat, 12 Jun 2021 18:16:13 +0000
Message-ID: <126599.rc650419706@nixpkgs.nixlore.dev>
In-Reply-To: <126599.rc650403464@nixpkgs.nixlore.dev>
References: <126599@nixpkgs.nixlore.dev> <126599.rc650403464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126599#discussion_r650419706
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/opl3bankeditor/common.nix b/pkgs/tools/audio/opl3bankeditor/common.nix
> @@ -0,0 +1,62 @@
> [...]
> +mkDerivation rec {
> +  inherit pname version;
> +
> +  src = fetchFromGitHub {
> +    owner = "Wohlstand";
> +    repo = pname;
> +    rev = "v${version}";
> +    fetchSubmodules = true;

Generally yes, I just didn't want to bother with it this week. I've opened an issue about it - https://github.com/Wohlstand/OPL3BankEditor/issues/185 - but I'll look into patching the CMake script to use our packages instead.

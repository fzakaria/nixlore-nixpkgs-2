From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.mne-python: 1.3.1 -> 1.5.1
Date: Sat, 11 Nov 2023 04:46:54 +0000
Message-ID: <258422.rc1390128246@nixpkgs.nixlore.dev>
In-Reply-To: <258422.patch.d0bf2a5aa952@nixpkgs.nixlore.dev>
References: <258422@nixpkgs.nixlore.dev> <258422.patch.d0bf2a5aa952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258422#discussion_r1390128246
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymatreader/default.nix b/pkgs/development/python-modules/pymatreader/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pname = "pymatreader";
> +  version = "0.0.31";
> +  format = "setuptools";
> +
> +  src = fetchFromGitLab {
> +    owner = "obob";
> +    repo = "pymatreader";
> +    rev = "v${version}";

refs/tags/v${version}

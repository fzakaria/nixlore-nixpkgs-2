From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feat/ Added nb
Date: Thu, 08 Oct 2020 12:22:43 +0000
Message-ID: <100019.rc501676941@nixpkgs.nixlore.dev>
In-Reply-To: <100019.patch.a3bb8ff2eeb4@nixpkgs.nixlore.dev>
References: <100019@nixpkgs.nixlore.dev> <100019.patch.a3bb8ff2eeb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100019#discussion_r501676941
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nb/default.nix b/pkgs/tools/misc/nb/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +in stdenv.mkDerivation {
> +  inherit name;
> +
> +  src = fetchgit {
> +    url    = "https://github.com/xwmx/nb.git";
> +    rev    = version;
> +    sha256 = "LXgLzO+rPCalkWBF79U2Y8r+wtTfSMMuHRYlT/wKd3g=";
> +  };

I believe currently `fetchFromGitHub` is preferred over `fetchgit if no submodules are needed?

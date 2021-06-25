From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] contour: init at 0.1.1
Date: Fri, 25 Jun 2021 17:22:20 +0000
Message-ID: <128101.rc658923452@nixpkgs.nixlore.dev>
In-Reply-To: <128101.rc658918603@nixpkgs.nixlore.dev>
References: <128101@nixpkgs.nixlore.dev> <128101.rc658918603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128101#discussion_r658923452
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/contour/default.nix b/pkgs/applications/terminal-emulators/contour/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "christianparpart";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-P7t+M75ZWjFcGWngcbaurdit6e+pb0ILljimhYqW0NI=";
> +    fetchSubmodules = true;

the v0.1.1 tag has submodules

https://github.com/christianparpart/contour/blob/v0.1.1/.gitmodules

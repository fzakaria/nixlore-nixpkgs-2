From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: initial package
Date: Mon, 23 Nov 2020 20:35:33 +0000
Message-ID: <104704.rc528980039@nixpkgs.nixlore.dev>
In-Reply-To: <104704.patch.9957c0e18aba@nixpkgs.nixlore.dev>
References: <104704@nixpkgs.nixlore.dev> <104704.patch.9957c0e18aba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104704#discussion_r528980039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  inherit pname;
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "wez";
> +    repo = pname;
> +    rev = "${version}";
> +    fetchSubmodules = true;

I would prefer it if we would use the system libraries instead of the vendored ones.

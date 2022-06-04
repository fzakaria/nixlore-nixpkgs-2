From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moserial: init at 3.0.21
Date: Sat, 04 Jun 2022 13:22:44 +0000
Message-ID: <164267.rc889531932@nixpkgs.nixlore.dev>
In-Reply-To: <164267.patch.11d9682b5770@nixpkgs.nixlore.dev>
References: <164267@nixpkgs.nixlore.dev> <164267.patch.11d9682b5770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164267#discussion_r889531932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/moserial/default.nix b/pkgs/tools/misc/moserial/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  pname = "moserial";
> +  version = "3.0.21";
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.gnome.org";
> +    owner = "GNOME";
> +    repo = pname;
> +    rev = "moserial_${builtins.replaceStrings [ "." ] [ "_" ] version}";

This should be lib.replaceStrings

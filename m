From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] phosh: init at 0.10.2
Date: Sat, 01 May 2021 05:43:38 +0000
Message-ID: <121226.rc624426035@nixpkgs.nixlore.dev>
In-Reply-To: <121226.patch.6704ec57101e@nixpkgs.nixlore.dev>
References: <121226@nixpkgs.nixlore.dev> <121226.patch.6704ec57101e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121226#discussion_r624426035
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
> @@ -0,0 +1,158 @@
> [...]
> +}:
> +
> +let
> +  gvc = fetchFromGitLab {
> +    domain = "gitlab.gnome.org";
> +    owner = "GNOME";
> +    repo = "libgnome-volume-control";
> +    rev = "ae1a34aafce7026b8c0f65a43c9192d756fe1057";

We might want to update this like the other GNOME components https://gitlab.gnome.org/GNOME/gnome-control-center/-/merge_requests/843

Though upstream still uses this version so it might be okay: https://source.puri.sm/Librem5/phosh/-/tree/master/subprojects

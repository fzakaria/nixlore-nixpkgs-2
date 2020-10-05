From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cagebreak: init at 1.4.2
Date: Mon, 05 Oct 2020 02:42:42 +0000
Message-ID: <99604.rc499323166@nixpkgs.nixlore.dev>
In-Reply-To: <99604.patch.c9cea8264e5b@nixpkgs.nixlore.dev>
References: <99604@nixpkgs.nixlore.dev> <99604.patch.c9cea8264e5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99604#discussion_r499323166
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/cagebreak/default.nix b/pkgs/applications/window-managers/cagebreak/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  passthru.tests.basic = nixosTests.cagebreak;
> +
> +  meta = with stdenv.lib; {
> +    description = "A Wayland tiling compositor inspired by ratpoison";
> +    homepage    = "https://github.com/project-repo/cagebreak";
> +    license     = licenses.mit;
> +    platforms   = platforms.linux;
> +    maintainers = with maintainers; [ berbiche ];

please don't vertically align these. it's a code style that was never suggested in the very minimal section in the manual (and I've been actively trying to purge this)

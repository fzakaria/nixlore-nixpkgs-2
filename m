From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 0.60.3 -> 0.61.2
Date: Tue, 25 Jan 2022 18:59:51 +0000
Message-ID: <154833.rc792029722@nixpkgs.nixlore.dev>
In-Reply-To: <154833.patch.b5fde728eee1@nixpkgs.nixlore.dev>
References: <154833@nixpkgs.nixlore.dev> <154833.patch.b5fde728eee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154833#discussion_r792029722
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
> @@ -57,10 +57,6 @@ python3.pkgs.buildPythonApplication rec {
>      # unsandboxed non-NixOS builds, see:
>      # https://github.com/NixOS/nixpkgs/issues/86131#issuecomment-711051774
>      ./boost-Do-not-add-system-paths-on-nix.patch
> -
> -    # Meson tries to update ld.so.cache which breaks when the target architecture
> -    # differs from the build host's.
> -    ./do-not-update-ldconfig-cache.patch

Remove the file as well?

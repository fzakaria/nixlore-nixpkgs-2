From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debugedit-unstable: init at e04296ddf / 2021-07-05
Date: Sat, 17 Jul 2021 13:59:47 +0000
Message-ID: <130419.rc671700957@nixpkgs.nixlore.dev>
In-Reply-To: <130419.patch.ed443e2213ee@nixpkgs.nixlore.dev>
References: <130419@nixpkgs.nixlore.dev> <130419.patch.ed443e2213ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130419#discussion_r671700957
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/debugedit/default.nix b/pkgs/development/tools/misc/debugedit/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  '';
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "debugedit provides programs and scripts for creating debuginfo and source file distributions, collect build-ids and rewrite source paths in DWARF data for debugging, tracing and profiling.";
> +    homepage = "https://sourceware.org/debugedit/";
> +    license = licenses.gpl2Plus;

Homepage says
> The debuginfo project as a whole can be redistributed under the GPLv3+. Some individual source files may also be redistributed under the GPLv2+ or under the LGPLv2+. See the headers of the individual files to learn which licenses apply. All licenses used are upward compatible with GPLv3+.

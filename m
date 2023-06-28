From: "baronleonardo" <baronleonardo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] add xfce-polkit
Date: Wed, 28 Jun 2023 10:02:26 +0000
Message-ID: <240110.rc1244989698@nixpkgs.nixlore.dev>
In-Reply-To: <240110.rc1243702032@nixpkgs.nixlore.dev>
References: <240110@nixpkgs.nixlore.dev> <240110.rc1243702032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240110#discussion_r1244989698
X-GitHub-Login: baronleonardo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/core/xfce-polkit/default.nix b/pkgs/desktops/xfce/core/xfce-polkit/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  meta = with lib; {
> +    description = "A simple PolicyKit authentication agent for XFCE";
> +    homepage = "https://github.com/ncopa/xfce-polkit";
> +    license = [ licenses.gpl2Plus ];
> +    platforms = platforms.unix;
> +    maintainers = teams.xfce.members;

done

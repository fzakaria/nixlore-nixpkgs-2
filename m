From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] add xfce-polkit
Date: Tue, 27 Jun 2023 13:04:31 +0000
Message-ID: <240110.rc1243702032@nixpkgs.nixlore.dev>
In-Reply-To: <240110.patch.093b24893f91@nixpkgs.nixlore.dev>
References: <240110@nixpkgs.nixlore.dev> <240110.patch.093b24893f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240110#discussion_r1243702032
X-GitHub-Login: bobby285271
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

We will appreciate if you can also list yourself in maintainers

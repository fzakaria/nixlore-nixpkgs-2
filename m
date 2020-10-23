From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radeon-profile-daemon: init at 20190603
Date: Fri, 23 Oct 2020 10:11:21 +0000
Message-ID: <101450.rc510780340@nixpkgs.nixlore.dev>
In-Reply-To: <101450.rc510773650@nixpkgs.nixlore.dev>
References: <101450@nixpkgs.nixlore.dev> <101450.rc510773650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101450#discussion_r510780340
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/radeon-profile-daemon/default.nix b/pkgs/tools/misc/radeon-profile-daemon/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Application to read current clocks of AMD Radeon cards";
> +    homepage    = "https://github.com/marazmista/radeon-profile";
> +    license     = licenses.gpl2Plus;
> +    platforms   = platforms.linux;
> +  };
> +

Sorry, but what changed?  Even github says that "no changes were made to the code".

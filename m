From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adaptivemm: init at unstable-20230116
Date: Wed, 12 Apr 2023 02:02:56 +0000
Message-ID: <225782.rc1163487585@nixpkgs.nixlore.dev>
In-Reply-To: <225782.patch.6c3d98dd0e1e@nixpkgs.nixlore.dev>
References: <225782@nixpkgs.nixlore.dev> <225782.patch.6c3d98dd0e1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225782#discussion_r1163487585
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/adaptivemm/default.nix b/pkgs/os-specific/linux/adaptivemm/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    cp $src/adaptivemmd.8 $out/share/man/man8/
> +  '';
> +
> +  meta = with lib; {
> +    description = "A userspace daemon for proactive free memory management";
> +    license = licenses.gpl2;
> +    platforms = platforms.linux;
> +  };

Add you as a maintainer too?

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctrlr: init at 6.0.36
Date: Fri, 27 Nov 2020 05:48:10 +0000
Message-ID: <105047.rc531394300@nixpkgs.nixlore.dev>
In-Reply-To: <105047.rc531171131@nixpkgs.nixlore.dev>
References: <105047@nixpkgs.nixlore.dev> <105047.rc531171131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105047#discussion_r531394300
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ctrlr/default.nix b/pkgs/applications/audio/ctrlr/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  enableParallelBuilding = true;
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [
> +    alsaLib curl freetype libX11 libXext libXinerama gtk3 webkitgtk

@SuperSandro2000 It links with libcurl

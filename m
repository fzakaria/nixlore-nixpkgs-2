From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ax25-tools: init at 0.0.10-rc5
Date: Sun, 25 Dec 2022 08:46:56 +0000
Message-ID: <207585.rc1056919648@nixpkgs.nixlore.dev>
In-Reply-To: <207585.patch.37d4940fbded@nixpkgs.nixlore.dev>
References: <207585@nixpkgs.nixlore.dev> <207585.patch.37d4940fbded@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207585#discussion_r1056919648
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/ax25-tools/default.nix b/pkgs/applications/radio/ax25-tools/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "sha256-kqnLi1iobcufVWMPxUyaRsWKIPyTvtUkuMERGQs2qgY=";
> +  };
> +
> +  configureFlags = [ "--sysconfdir=/etc" ];
> +
> +  meta = with lib; {
> +    description = "Non-GUI tools used to configure an AX.25 enabled computer";
> +    homepage = "https://www.linux-ax25.org/wiki/ax25-tools";

This URL is dead

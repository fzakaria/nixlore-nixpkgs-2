From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morgen: init at 2.4.3
Date: Tue, 25 Jan 2022 02:03:30 +0000
Message-ID: <148154.rc791298125@nixpkgs.nixlore.dev>
In-Reply-To: <148154.rc791103741@nixpkgs.nixlore.dev>
References: <148154@nixpkgs.nixlore.dev> <148154.rc791103741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148154#discussion_r791298125
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/morgen/default.nix b/pkgs/applications/office/morgen/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  buildInputs = [ alsa-lib gtk3 libxshmfence mesa nss ];
> +
> +  dontBuild = true;
> +  dontConfigure = true;
> +
> +  unpackPhase = ''
> +    dpkg-deb -x ${src} ./
> +  '';

The explanation makes a lot of sense, thank you. Maybe the tedious part is remembering the last bit of the unpack, but it is not an issue.

I have updated the code.

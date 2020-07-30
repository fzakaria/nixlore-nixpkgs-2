From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdhomerun-config-gui: init at 20200521
Date: Thu, 30 Jul 2020 21:42:28 +0000
Message-ID: <94254.rc463288173@nixpkgs.nixlore.dev>
In-Reply-To: <94254@nixpkgs.nixlore.dev>
References: <94254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94254#discussion_r463288173
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/hdhomerun_config_gui/default.nix b/pkgs/applications/video/hdhomerun_config_gui/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    mkdir -p $out/usr/bin/
> +    install -Dm 755 hdhomerun_config_gui $out/usr/bin/hdhomerun_config_gui
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Implements the libhdhomerun protocol for use with Silicondust HDHomeRun TV tuners";
> +    homepage = "https://www.silicondust.com/support/linux";
> +    license = licenses.lgpl21Only;

The `COPYING` file claims GPL3.

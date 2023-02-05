From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptsd: 0.5.1 -> 1.0.0
Date: Sun, 05 Feb 2023 12:18:12 +0000
Message-ID: <214084.rc1096675322@nixpkgs.nixlore.dev>
In-Reply-To: <214084.patch.32d143a6f87d@nixpkgs.nixlore.dev>
References: <214084@nixpkgs.nixlore.dev> <214084.patch.32d143a6f87d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214084#discussion_r1096675322
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/iptsd/default.nix b/pkgs/applications/misc/iptsd/default.nix
> @@ -1,37 +1,67 @@
> [...]
> +      #--replace "install_dir: rulesdir" "install_dir: datadir" \
>    '';
> +
>    mesonFlags = [
>      "-Dservice_manager=systemd"
>      "-Dsample_config=false"
> -    "-Ddebug_tool=false"
> +    "-Ddebug_tools="

=false?

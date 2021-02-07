From: "guyonvarch" <guyonvarch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edir: init at 2.7.3
Date: Sun, 07 Feb 2021 14:46:46 +0000
Message-ID: <112290.rc571628056@nixpkgs.nixlore.dev>
In-Reply-To: <112290.rc571616410@nixpkgs.nixlore.dev>
References: <112290@nixpkgs.nixlore.dev> <112290.rc571616410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112290#discussion_r571628056
X-GitHub-Login: guyonvarch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/edir/default.nix b/pkgs/tools/misc/edir/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +    inherit pname version;
> +    sha256 = "06nsy9ikljc437368l38hsw75whacn3j6jwmdgg766q61pnifhkp";
> +  };
> +
> +  meta = with lib; {
> +    description = "Program to rename and remove files and directories using your editor";
> +    homepage = "https://github.com/bulletmark/edir";
> +    license = licenses.gpl3;

Updated, thanks!

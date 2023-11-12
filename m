From: "crschnick" <crschnick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpipe: init at 1.7.3
Date: Sun, 12 Nov 2023 21:24:38 +0000
Message-ID: <259855.rc1390485289@nixpkgs.nixlore.dev>
In-Reply-To: <259855.rc1390484919@nixpkgs.nixlore.dev>
References: <259855@nixpkgs.nixlore.dev> <259855.rc1390484919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259855#discussion_r1390485289
X-GitHub-Login: crschnick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/xpipe/default.nix b/pkgs/applications/networking/xpipe/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +
> +  desktopItem = makeDesktopItem {
> +    categories = [ "Network" ];
> +    comment = "Your entire server infrastructure at your fingertips";
> +    desktopName = displayname;
> +    exec = "/opt/${pname}/cli/bin/xpipe open %U";
> +    genericName = "Shell connection hub";
> +    icon = "/opt/${pname}/logo.png";

They will work because they are replaced in line 106/107

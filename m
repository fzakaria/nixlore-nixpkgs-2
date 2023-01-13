From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] JXplorer: init at 3.3.1.2
Date: Fri, 13 Jan 2023 16:28:28 +0000
Message-ID: <210461.rc1069663190@nixpkgs.nixlore.dev>
In-Reply-To: <210461.patch.20060ea76978@nixpkgs.nixlore.dev>
References: <210461@nixpkgs.nixlore.dev> <210461.patch.20060ea76978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210461#discussion_r1069663190
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/jxplorer/default.nix b/pkgs/applications/networking/jxplorer/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    install -Dm644 images/JX128.png "$out/share/pixmaps/${pname}.png"
> +  '';
> +
> +  meta = with lib; {
> +    description = "A Java Ldap Browser";
> +    homepage    = "https://sourceforge.net/projects/jxplorer/";
> +    license     = "CA Open Source Licence Version 1.0";
> +    maintainers = with maintainers; [ benwbooth ];

FYI: you need to add yourself as a maintainer in the maintainers list:

https://github.com/NixOS/nixpkgs/blob/62d571148a24889811b8f4cdb69c05eb00d260ba/maintainers/maintainer-list.nix#L1

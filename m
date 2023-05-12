From: "benwbooth" <benwbooth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] JXplorer: init at 3.3.1.2
Date: Fri, 12 May 2023 00:09:52 +0000
Message-ID: <210461.rc1191791688@nixpkgs.nixlore.dev>
In-Reply-To: <210461.rc1191727812@nixpkgs.nixlore.dev>
References: <210461@nixpkgs.nixlore.dev> <210461.rc1191727812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210461#discussion_r1191791688
X-GitHub-Login: benwbooth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/jxplorer/default.nix b/pkgs/applications/networking/jxplorer/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    cp -r "${jxplorerItem}/." "$out"
> +    install -Dm644 images/JX128.png "$out/share/pixmaps/${pname}.png"
> +  '';
> +
> +  meta = with lib; {
> +    description = "A Java Ldap Browser";
> +    homepage    = "https://sourceforge.net/projects/jxplorer/";
> +    license     = "CA Open Source Licence Version 1.0";

I couldn't find a url or spdxId for this license. I can't find any other software that uses it. Is it OK to add it lib.licenses without a url or spdxId?

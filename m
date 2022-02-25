From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] briar-desktop: init at 0.2.1-beta
Date: Fri, 25 Feb 2022 07:19:12 +0000
Message-ID: <157291.rc814528520@nixpkgs.nixlore.dev>
In-Reply-To: <157291.patch.8f3aeec2d1d4@nixpkgs.nixlore.dev>
References: <157291@nixpkgs.nixlore.dev> <157291.patch.8f3aeec2d1d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157291#discussion_r814528520
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/briar-desktop/default.nix b/pkgs/applications/networking/instant-messengers/briar-desktop/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    mv $out/bin/eclair-node.sh $out/bin/eclair-node
> +    rm $out/bin/eclair-node.bat
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A scala implementation of the Lightning Network";

Lightning Network? Isn't it Briar?

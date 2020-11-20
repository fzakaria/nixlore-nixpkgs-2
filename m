From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclear: init at 0.6.6
Date: Fri, 20 Nov 2020 00:44:37 +0000
Message-ID: <102497.rc527315749@nixpkgs.nixlore.dev>
In-Reply-To: <102497.rc525737593@nixpkgs.nixlore.dev>
References: <102497@nixpkgs.nixlore.dev> <102497.rc525737593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102497#discussion_r527315749
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/nuclear/default.nix b/pkgs/applications/audio/nuclear/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    cp -r ${appimageContents}/usr/share/icons $out/share
> +  '';
> +
> +  meta = with lib; {
> +    description = "Streaming music player that finds free music for you";
> +    homepage = "https://nuclear.js.org/";
> +    license = licenses.agpl3Plus;
> +    maintainers = [ maintainers.ivar ];

Why? The full maintainer list doesn't need to be in scope, and this looks a lot nicer IMO.

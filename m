From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpuppr: init at 0.9.0
Date: Mon, 01 May 2023 14:41:44 +0000
Message-ID: <229281.rc1181622247@nixpkgs.nixlore.dev>
In-Reply-To: <229281.patch.5be920fe55b9@nixpkgs.nixlore.dev>
References: <229281@nixpkgs.nixlore.dev> <229281.patch.5be920fe55b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229281#discussion_r1181622247
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/vpuppr/default.nix b/pkgs/applications/graphics/vpuppr/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "VTuber application made with Godot 3.5";
> +    homepage = "https://github.com/virtual-puppet-project/vpuppr";
> +    license = licenses.mit;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with maintainers; [ JonBoyleCoding ];

You might have to add yourself to maintainers/maintainer-list.nix (I couldn't find you there).

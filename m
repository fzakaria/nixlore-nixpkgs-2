From: "dan4ik605743" <dan4ik605743@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-bin: init at 89.0.2-1
Date: Sat, 03 Jul 2021 11:55:51 +0000
Message-ID: <129081.rc663356870@nixpkgs.nixlore.dev>
In-Reply-To: <129081.rc663356396@nixpkgs.nixlore.dev>
References: <129081@nixpkgs.nixlore.dev> <129081.rc663356396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129081#discussion_r663356870
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/librewolf-bin/default.nix b/pkgs/applications/networking/browsers/librewolf-bin/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    '';
> +
> +  meta = with lib; {
> +    description = "A fork of Firefox, focused on privacy, security and freedom.";
> +    homepage = "https://librewolf-community.gitlab.io/";
> +    license = licenses.mpl20;
> +    maintainers = with maintainers; [ dan4ik605743 ];
> +    platforms = platforms.linux;

@L-as 
platforms.x86_64-linux
Right?

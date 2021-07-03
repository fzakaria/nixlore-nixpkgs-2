From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-bin: init at 89.0.2-1
Date: Sat, 03 Jul 2021 11:50:19 +0000
Message-ID: <129081.rc663356396@nixpkgs.nixlore.dev>
In-Reply-To: <129081.patch.08ca5f9832ac@nixpkgs.nixlore.dev>
References: <129081@nixpkgs.nixlore.dev> <129081.patch.08ca5f9832ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129081#discussion_r663356396
X-GitHub-Login: L-as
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

This is incorrect. The binary build only supports x86_64-linux.

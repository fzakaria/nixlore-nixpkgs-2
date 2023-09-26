From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Tue, 26 Sep 2023 23:32:20 +0000
Message-ID: <247256.rc1337876077@nixpkgs.nixlore.dev>
In-Reply-To: <247256.patch.4a45704d344b@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.patch.4a45704d344b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1337876077
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/xrdp/default.nix b/pkgs/applications/networking/remote/xrdp/default.nix
> @@ -100,8 +148,9 @@ let
>        description = "An open source RDP server";
>        homepage = "https://github.com/neutrinolabs/xrdp";
>        license = licenses.asl20;
> -      maintainers = with maintainers; [ chvp ];
> +      maintainers = with maintainers; [ chvp lucasew ];
>        platforms = platforms.linux;
> +      sourceProvenance = [ sourceTypes.fromSource ];

That's the default and shouldn't really be repeated

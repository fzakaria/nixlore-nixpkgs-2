From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtabmap: unstable-2022-02-07 -> unstable-2022-09-24
Date: Fri, 23 Sep 2022 20:56:50 +0000
Message-ID: <192641.rc979059086@nixpkgs.nixlore.dev>
In-Reply-To: <192641.patch.48a3044d8dc5@nixpkgs.nixlore.dev>
References: <192641@nixpkgs.nixlore.dev> <192641.patch.48a3044d8dc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192641#discussion_r979059086
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/rtabmap/default.nix b/pkgs/applications/video/rtabmap/default.nix
> @@ -55,5 +55,6 @@ stdenv.mkDerivation rec {
>      license = licenses.bsd3;
>      maintainers = with maintainers; [ ckie ];
>      platforms = with platforms; linux;
> +    broken = true; # at 2022-09-23

Please add a short comment why it got marked broken.

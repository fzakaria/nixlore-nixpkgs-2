From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] maintainers: mobile: add members and packages
Date: Tue, 22 Nov 2022 09:43:53 +0000
Message-ID: <202325.rc1029097245@nixpkgs.nixlore.dev>
In-Reply-To: <202325.patch.f691ff2c130f@nixpkgs.nixlore.dev>
References: <202325@nixpkgs.nixlore.dev> <202325.patch.f691ff2c130f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202325#discussion_r1029097245
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/squeekboard/default.nix b/pkgs/applications/accessibility/squeekboard/default.nix
> @@ -72,7 +72,7 @@ stdenv.mkDerivation rec {
>      description = "A virtual keyboard supporting Wayland";
>      homepage = "https://source.puri.sm/Librem5/squeekboard";
>      license = licenses.gpl3Plus;
> -    maintainers = with maintainers; [ artturin tomfitzhenry ];
> +    maintainers = with maintainers; [ artturin ] + teams.mobile.members;

Oops, wrong operator.

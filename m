From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_Snapcast:_0.23.0_=E2=86=92_0.24.0;_add_a_missin?= =?utf-8?q?g_enum_value?=
Date: Tue, 06 Apr 2021 22:47:28 +0000
Message-ID: <117554.rc608227466@nixpkgs.nixlore.dev>
In-Reply-To: <117554.patch.a32d17941f6c@nixpkgs.nixlore.dev>
References: <117554@nixpkgs.nixlore.dev> <117554.patch.a32d17941f6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117554#discussion_r608227466
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/snapcast/default.nix b/pkgs/applications/audio/snapcast/default.nix
> @@ -64,6 +64,6 @@ stdenv.mkDerivation rec {
>      description = "Synchronous multi-room audio player";
>      homepage = "https://github.com/badaix/snapcast";
>      maintainers = with maintainers; [ fpletz ];
> -    license = licenses.gpl3;
> +    license = licenses.gpl3Plus;

https://github.com/badaix/snapcast/blob/master/server/config.cpp#L8

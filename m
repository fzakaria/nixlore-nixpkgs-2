From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt514.qtbase: add fix build for gcc-11 (upstream backports)
Date: Tue, 30 Nov 2021 21:35:57 +0000
Message-ID: <147835.rc759678209@nixpkgs.nixlore.dev>
In-Reply-To: <147835.rc759602315@nixpkgs.nixlore.dev>
References: <147835@nixpkgs.nixlore.dev> <147835.rc759602315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147835#discussion_r759678209
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.14/qtbase.patch.d/813a928c7c3cf98670b6043149880ed5c955efb9.patch b/pkgs/development/libraries/qt-5/5.14/qtbase.patch.d/813a928c7c3cf98670b6043149880ed5c955efb9.patch
> @@ -0,0 +1,53 @@
> +Non-conflicting bits from

Great catch! Yeah, I was picking needed hunks from that file and committed it by accident. Removed.

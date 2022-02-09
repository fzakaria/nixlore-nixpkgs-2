From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add myself as maintainer, drop eelco
Date: Wed, 09 Feb 2022 17:52:54 +0000
Message-ID: <158810.rc802939096@nixpkgs.nixlore.dev>
In-Reply-To: <158810.patch.b63e6649a6fa@nixpkgs.nixlore.dev>
References: <158810@nixpkgs.nixlore.dev> <158810.patch.b63e6649a6fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158810#discussion_r802939096
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -616,6 +616,6 @@ stdenv.mkDerivation {
>      license = licenses.lgpl21Plus;
>      platforms = platforms.linux;
>      priority = 10;
> -    maintainers = with maintainers; [ eelco flokli kloenk ];

kicked out @edolstra because he has not touch systemd for a long time.

From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xorgserver: 1.20.9 -> 1.20.10 (CVE-2020-14360 CVE-2020-25712)
Date: Fri, 04 Dec 2020 12:19:55 +0000
Message-ID: <105631.c738754109@nixpkgs.nixlore.dev>
In-Reply-To: <105631@nixpkgs.nixlore.dev>
References: <105631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105631#issuecomment-738754109
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebuilt my system with this, it fixes a xorg crash on startup for me (probably related to the CVE). ofBorg fails to build `/nix/store/3f2kq1iwnih2ajyh1hj7ildwfy264f64-dbus-1.drv` on aarch64. Do you know if that is a regression @mweinelt?

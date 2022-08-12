From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Attempt to source .profile if .xprofile not found
Date: Fri, 12 Aug 2022 09:28:48 +0000
Message-ID: <185987.c1212913852@nixpkgs.nixlore.dev>
In-Reply-To: <185987@nixpkgs.nixlore.dev>
References: <185987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185987#issuecomment-1212913852
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kira-bruneau This behavior is to mirror the behavior on:

 - Ubuntu: https://help.ubuntu.com/community/EnvironmentVariables#A.2BAH4-.2F.profile
 - SDDM: https://github.com/sddm/sddm/blob/develop/data/scripts/Xsession
 - Gentoo: https://github.com/gentoo/gentoo-portage-rsync-mirror/blob/master/x11-misc/slim/files/Xsession-r3#L14
 - GDM: https://gitlab.gnome.org/GNOME/gdm/-/blob/main/data/Xsession.in#L38

nixOS xsession wrapper doesn't and is the odd one out here.

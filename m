From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgsf: 1.14.47 -> 1.14.48
Date: Fri, 21 Jan 2022 14:32:27 +0000
Message-ID: <153214.c1018555103@nixpkgs.nixlore.dev>
In-Reply-To: <153214@nixpkgs.nixlore.dev>
References: <153214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153214#issuecomment-1018555103
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/libgsf/-/compare/LIBGSF_1_14_47...LIBGSF_1_14_48

Change looks good to me, probably can target master as there are only ~121 rebuilds on x86_64-linux.

> * Fix win32 build.
> * Add "zip64" readable property of GsfInfileZip.

Successfully builds `abiword cinnamon.nemo crackxls goffice grisbi libextractor libgsf libpst libwpd libwpd_08 msitools nip2 tracker-miners vips wv wv2 xfce.tumbler` on x86_64-linux

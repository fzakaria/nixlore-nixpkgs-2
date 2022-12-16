From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution-ews: Crashes in GNOME
Date: Fri, 16 Dec 2022 20:19:48 +0000
Message-ID: <140853.c1355548479@nixpkgs.nixlore.dev>
In-Reply-To: <140853@nixpkgs.nixlore.dev>
References: <140853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140853#issuecomment-1355548479
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately evolution has a function e_util_ref_settings that defeats the automatic patching to save memory:
https://gitlab.gnome.org/GNOME/evolution/-/issues/1998#note_1602389
https://gitlab.gnome.org/GNOME/evolution/-/blob/master/src/e-util/e-misc-utils.c#L3359

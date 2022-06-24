From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't change screen resolutions in Plasma
Date: Fri, 24 Jun 2022 06:08:44 +0000
Message-ID: <178393.c1165233068@nixpkgs.nixlore.dev>
In-Reply-To: <178393@nixpkgs.nixlore.dev>
References: <178393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178393#issuecomment-1165233068
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try it in an X11 session on the laptop? I can change resolutions fine when using X11, I suspect it may be an issue with https://invent.kde.org/plasma/kwin/-/merge_requests/2235.

The panel on one of the laptops only reports 3840x2160 (have checked the EDID) and the integrated HD 530 can't handle it well, so I want to run it lower. X11's fake modes work fine, kwin's fake don't.

EDIT: Same for the other laptop, only reports 3456x2160

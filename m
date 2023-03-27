From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-desktop: fix opening orca screen reader settings from kde systemsettings and kcmshell5 in kcm_access kcm
Date: Mon, 27 Mar 2023 08:13:28 +0000
Message-ID: <219498.c1484700870@nixpkgs.nixlore.dev>
In-Reply-To: <219498@nixpkgs.nixlore.dev>
References: <219498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219498#issuecomment-1484700870
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More specifically, looking at this: https://invent.kde.org/plasma/plasma-desktop/-/blob/8d431e55f83f1bb8b6a0b646997d174953e81f32/kcms/access/kcmaccess.cpp#L172

We'd need both Orca and gsettings in PATH, which I'm not sure is a good idea for all users...

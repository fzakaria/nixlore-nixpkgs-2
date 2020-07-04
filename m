From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: NixOS drun desktop entry paths fixed
Date: Sat, 04 Jul 2020 13:17:09 +0000
Message-ID: <92264.c653765244@nixpkgs.nixlore.dev>
In-Reply-To: <92264@nixpkgs.nixlore.dev>
References: <92264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92264#issuecomment-653765244
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think you should remove searching to $XDG_DATA_DIRS/applications. The patch should make rofi look *additionally* to the profile. Also maybe it's better to use $XDG_CONFIG_HOME to find the profile, but I'm not a xdg specialist.

From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.dash-to-panel: 43 -> 45
Date: Sat, 13 Nov 2021 20:33:01 +0000
Message-ID: <144960.c968131893@nixpkgs.nixlore.dev>
In-Reply-To: <144960@nixpkgs.nixlore.dev>
References: <144960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144960#issuecomment-968131893
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They just released v45 with GNOME 41 support: https://github.com/home-sweet-gnome/dash-to-panel/releases/tag/v45

Please keep the upgrades as separate commits: v45 also drops support for GNOME 40, this will make possible backporting or pinning easier.

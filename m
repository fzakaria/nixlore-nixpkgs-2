From: "alexjp" <alexjp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: sddm-unstable
Date: Sat, 27 May 2023 23:41:12 +0000
Message-ID: <233965.c1565742100@nixpkgs.nixlore.dev>
In-Reply-To: <233965@nixpkgs.nixlore.dev>
References: <233965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233965#issuecomment-1565742100
X-GitHub-Login: alexjp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aviallon Maybe its not needed now. I have been using wayland sddm for a long time, and it was how i learned to set it up.

from here: https://wiki.archlinux.org/title/SDDM#Running_under_Wayland and several sddm github issues like https://github.com/sddm/sddm/issues/1628 (aleixpol explains layer-shell here) and from invent.kde.org: https://invent.kde.org/plasma/plasma-workspace/-/blob/master/sddm-wayland-session/plasma-wayland.conf

specially, the invent.kde.org file configures it that way, with the exception of the input method.

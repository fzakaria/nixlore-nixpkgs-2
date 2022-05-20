From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord and Slack crash if a gnome notification of theirs is clicked
Date: Fri, 20 May 2022 21:11:38 +0000
Message-ID: <173783.c1133380924@nixpkgs.nixlore.dev>
In-Reply-To: <173783@nixpkgs.nixlore.dev>
References: <173783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173783#issuecomment-1133380924
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair chance it's this fixed libnotify issue: https://gitlab.gnome.org/GNOME/libnotify/-/merge_requests/26 which was merged in #172287 and is now in the unstable branches.

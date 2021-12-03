From: "AdsonCicilioti" <AdsonCicilioti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Extension X11 Gestures hardcodes Touchegg path
Date: Fri, 03 Dec 2021 12:15:50 +0000
Message-ID: <137621.c985472168@nixpkgs.nixlore.dev>
In-Reply-To: <137621@nixpkgs.nixlore.dev>
References: <137621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137621#issuecomment-985472168
X-GitHub-Login: AdsonCicilioti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a workaround. I created a blank `.config/touchegg/touchegg.conf`. So the extension managed to populate the file with its gestures and now I only have the extension gestures. But the "Not installed" alert still persist.

From: "Feliix42" <Feliix42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg-server fails to start on 22.05: "no screens found"
Date: Tue, 06 Sep 2022 13:41:29 +0000
Message-ID: <177775.c1238169196@nixpkgs.nixlore.dev>
In-Reply-To: <177775@nixpkgs.nixlore.dev>
References: <177775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177775#issuecomment-1238169196
X-GitHub-Login: Feliix42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am now using kernel version 5.19 and for `sddm` this made no difference, unfortunately. It worked for `lightdm` and `greetd` (the latter with `wlgreet`).

But, I encountered the error sporadically in `greetd` again (which is wl-based). The message was similar, but the problem could be fixed by logging in on another tty and restarting the service. That would indicate that the problem is not specific to Xorg and may be related to some incorrect dependencies in systemd or the driver not loading in time? I'm not an expert on this, so that's pure guesswork.

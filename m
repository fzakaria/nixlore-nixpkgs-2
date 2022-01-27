From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox: 96.0.2 -> 96.0.3; firefox-bin: 96.0.2 -> 96.0.3; firefox-esr-91: 91.5.0esr -> 91.5.1esr
Date: Thu, 27 Jan 2022 09:34:06 +0000
Message-ID: <156937.c1023015436@nixpkgs.nixlore.dev>
In-Reply-To: <156937@nixpkgs.nixlore.dev>
References: <156937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156937#issuecomment-1023015436
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested firefox-wayland on x86_64-linux/sway/pipewire. 

Had a bit of a hiccup with the permission dialogs on the gum test page. It asked for webcam access, granted, works. Moved on to the microphone page, it wouldn't ask for microphone permissions until I restarted firefox. Same behaviour when I moved on to screensharing page, no permission popup until I restarted firefox. Very weird, I hope this is not a regression and only a flakyness of my desktop right now.

(Seems to be a regression in wlroots https://gitlab.freedesktop.org/wlroots/wlroots/-/merge_requests/3436; via lvkm on Matrix)

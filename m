From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtaudio: 5.2.0 -> 6.0.1
Date: Fri, 26 Apr 2024 04:32:36 +0000
Message-ID: <245075.c2078611399@nixpkgs.nixlore.dev>
In-Reply-To: <245075@nixpkgs.nixlore.dev>
References: <245075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245075#issuecomment-2078611399
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least one of those applications (zrythm) has been updated to work with rtaudio v6, but is waiting on this package to be updated before our package can be updated. zrythm is waiting on the gnome 46 PR to be merged too, so this is not its only holdup. I don't know about the radio packages though. Merging as rtaudio_6 might be the way to go for now.

SoapyAudio hasn't been updated in a while and there has been an issue to update it since last year, so it looks like there's a chance it might not get updated to support rtaudio 6.
https://github.com/pothosware/SoapyAudio/issues/21

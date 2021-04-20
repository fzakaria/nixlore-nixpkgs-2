From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Core dump at login when using `services.xserver.extraLayouts`
Date: Tue, 20 Apr 2021 07:33:15 +0000
Message-ID: <119811.c823048237@nixpkgs.nixlore.dev>
In-Reply-To: <119811@nixpkgs.nixlore.dev>
References: <119811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119811#issuecomment-823048237
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, possibly. The command needs a running X server, though: we need to start a headless one, like Xvfb, set the DISPLAY and run xkbcomp. A good idea, and easier to implement, is to mention that command in the manual for testing.

I don't have time to work on this now, but if you make a PR I'll review it.

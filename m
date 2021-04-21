From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amarok: no sound when trying to play files
Date: Wed, 21 Apr 2021 13:59:41 +0000
Message-ID: <103543.c824084589@nixpkgs.nixlore.dev>
In-Reply-To: <103543@nixpkgs.nixlore.dev>
References: <103543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103543#issuecomment-824084589
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this on 20.09 but not on unstable (presumably as of #116413). In 2.9.71 the "Configure Phonon" configuration is gone but it just works.

If you're not on kde you'll need to manually install `libsForQt5.phonon-backend-gstreamer` or `libsForQt5.phonon-backend-vlc`. It seems that vlc may require pulseaudio to be enabled but I prefer gstreamer so I didn't test it out.

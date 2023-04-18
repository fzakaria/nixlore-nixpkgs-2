From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 112.0+ crashes on Wayland with scaling
Date: Tue, 18 Apr 2023 08:16:39 +0000
Message-ID: <226539.c1512657735@nixpkgs.nixlore.dev>
In-Reply-To: <226539@nixpkgs.nixlore.dev>
References: <226539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226539#issuecomment-1512657735
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed the same after recent upgrade. firefox crashed on me at least twice just in past two days on wayland.

/nix/store/pidpcf621di8xkp41b0anb61rjfalh9w-firefox-112.0/bin/firefox

.gnome-shell-wr[1640]: WL: error in client communication (pid 10140)
firefox.desktop[10140]: ExceptionHandler::GenerateDump cloned child 249298
firefox.desktop[10140]: ExceptionHandler::SendContinueSignalToChild sent continue signal to child
firefox.desktop[249298]: ExceptionHandler::WaitForContinueSignal waiting for continue signal...
firefox.desktop[211962]: Exiting due to channel error.
firefox.desktop[249176]: Exiting due to channel error.

Update: after some point, firefox is completely dying on me. Crashing every few minutes, completely unusable.
Have to try firefox-beta for workaround now..

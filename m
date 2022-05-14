From: "Erfboom" <Erfboom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 42: On-screen keyboard broken
Date: Sat, 14 May 2022 00:40:25 +0000
Message-ID: <172629.c1126594523@nixpkgs.nixlore.dev>
In-Reply-To: <172629@nixpkgs.nixlore.dev>
References: <172629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172629#issuecomment-1126594523
X-GitHub-Login: Erfboom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So for me it maybe works in the session manager, but sometimes I have to enable it in the accessibility settings. Once in gnome, it works for anything gnome related, but I can't swipe up to bring it up (and I believe the other gestures haven't worked for me as well). It doesn't work in any QT5 app I have (kate, dolphin, konsole), but it does work in Firefox and Thunderbird provided I export MOZ_USE_XINPUT2=1 MOZ_ENABLE_WAYLAND=1. Xinput will allow firefox to respond to touch gestures (pinch to zoom) and enable wayland will allow the keyboard to appear for almost all text boxes within firefox (but it has issues with extensions: bitwarden).

Sometimes even in the gnome apps, and firefox, I have to tap the text box a few times until the keyboard appears, but as a 2-in-1 user myself, the lack of OSK makes gnome unusable with any programs that aren't provided by gnome in tablet mode.

Finally, exporting QT_QPA_PLATFORM=wayland in environments nor commandline seems to have an affect on the KDE QT5 apps.

From: "kouyk" <kouyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi-ffmpeg-codecs: 94.0.4606.50 -> 97.0.4692.56
Date: Sat, 08 Jan 2022 18:30:05 +0000
Message-ID: <153247.c1008095479@nixpkgs.nixlore.dev>
In-Reply-To: <153247@nixpkgs.nixlore.dev>
References: <153247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153247#issuecomment-1008095479
X-GitHub-Login: kouyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I heard back from the Vivaldi team and they thankfully provided me the correct URL we should be using for the 97.x version of vivaldi-ffmpeg-codecs with Vivaldi 5.0 so I've updated the PR to reflect this new URL and now this change should be a lot less controversial! :)

That's great to hear, though I was wondering about the source of the codec package in which vivaldi depends on. It seems to be the Chromium beta published by the official chromium team [here](https://launchpad.net/~chromium-team/+archive/ubuntu/beta/+packages). From what it seems, the platform doesn't keep old versions, which raises the same concern as the pkgs from arch, i.e. this will fail to build everytime chromium beta releases an update.

Not too sure if the retention policy of snaps are any better, I will go check out older versions of vivaldi and see if the snap version of ffmpeg codecs are still accessible.

Otherwise LGTM, since it resolves the problem for the time being.

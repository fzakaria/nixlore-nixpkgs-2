From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 0.3.38 -> 0.3.39
Date: Sun, 31 Oct 2021 14:24:08 +0000
Message-ID: <142865.c955710206@nixpkgs.nixlore.dev>
In-Reply-To: <142865@nixpkgs.nixlore.dev>
References: <142865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142865#issuecomment-955710206
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, after a reboot I don't need pw-jack for running patchage etc, as the pipewire libjack path is in LD_LIBRARY_PATH by default, so indeed nothing related to this PR.

Haven't discovered any other problems all week either so this should be good to go.
That is to say I've used various combinations of: native pw applications, pulse applications, jack applications, usb soundcards, bluetooth headset with no issues.

@jtojnar mind giving this another review round (or just merging it)?

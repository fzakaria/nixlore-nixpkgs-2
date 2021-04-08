From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] tracker: 3.0.3 -> 3.1.1
Date: Thu, 08 Apr 2021 07:17:20 +0000
Message-ID: <118365.c815515283@nixpkgs.nixlore.dev>
In-Reply-To: <118365@nixpkgs.nixlore.dev>
References: <118365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118365#issuecomment-815515283
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copy-pasting my reply from the issue thread for increased visibility:

Looking at the commits we need more than one patch since e.g. dad7a4b6 in the same MR adds the helper functions that are used to fix the issue. Quoting upstream https://gitlab.gnome.org/GNOME/tracker/-/issues/292#note_1076661

> GNOME 40.1 is scheduled for May 1st from a look at https://wiki.gnome.org/Forty. I'll be releasing Tracker 3.1.2 around then the latest :). In the mean time it's fair to pick the fix.

I don't know if there is a nice nix(pkgs) way to pick a range of commits as patches? Alternatively, is it allowed to go to version `unstable-2021-04-07` and use the non-master commit e1c060e3e495491ee424d21cb2d10abcd474f793 for the time being?

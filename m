From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zbar: disable dbus by default because the implementation is buggy
Date: Sun, 31 Oct 2021 20:39:47 +0000
Message-ID: <143039.c955787887@nixpkgs.nixlore.dev>
In-Reply-To: <143039@nixpkgs.nixlore.dev>
References: <143039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143039#issuecomment-955787887
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have evidence that the support is "super experimental" or that the errors are spurious? To me this just sounds like the dbus configuration isn't installed, which would happen if e.g. running from a nix-shell instead of something like environment.systemPackages.

I have not much experience with dbus, but the feature was merged in https://github.com/mchehab/zbar/commit/a8be6a7bbb7d12ed0f6535b0e201a594416c77d3 and as far as I could see there have been no changes to this code since. 
The bug report has a report from OpenSUSE as well, and the warning is always printed, so my conclusion was that it’s not been tested very well.

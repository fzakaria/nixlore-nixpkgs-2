From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zbar: disable dbus by default because the implementation is buggy
Date: Tue, 26 Oct 2021 20:05:34 +0000
Message-ID: <143039.c952282390@nixpkgs.nixlore.dev>
In-Reply-To: <143039@nixpkgs.nixlore.dev>
References: <143039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143039#issuecomment-952282390
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a huge fan of disabling features that someone thought worth including (and presumably needed/tested) based on a single bug report that upstream has not even acknowledged. Especially giving less than 1h for package maintainers to look at the pull request...

Do you have evidence that the support is "super experimental" or that the errors are spurious? To me this just sounds like the dbus configuration isn't installed, which would happen if e.g. running from a nix-shell instead of something like environment.systemPackages.

From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: device files for Brother DS-620 scanner owned by group "disk" despite udev rules
Date: Thu, 01 Oct 2020 12:21:12 +0000
Message-ID: <99221.c702096627@nixpkgs.nixlore.dev>
In-Reply-To: <99221@nixpkgs.nixlore.dev>
References: <99221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99221#issuecomment-702096627
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I seem to be able to reproduce this, but something is even stranger on my end: if I launch `simple-scan` via a keyboard shortcut (or from a terminal which itself was launched from a keyboard shortcut), it works just fine. But if I launch `simple-scan` through the normal `gnome-shell` application launcher (or a terminal started from the same), it fails.

@pmahoney Just to make sure I'm not imagining things... does Simple Scan work for you if launched from a keyboard shortcut like this:

![2020-10-01_13-19](https://user-images.githubusercontent.com/24193/94808365-f608cd00-03e8-11eb-95d5-f8bce974bb6b.png)

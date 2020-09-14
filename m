From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GnuPG: add scdaemon shared access patch
Date: Mon, 14 Sep 2020 15:46:43 +0000
Message-ID: <97951.c692144957@nixpkgs.nixlore.dev>
In-Reply-To: <97951@nixpkgs.nixlore.dev>
References: <97951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97951#issuecomment-692144957
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Added description with links. Let me know if you would like to see something more.

@uosis That's great, comments thanks.

Should this patch use `fetchpatch` (making it easier to update the patch given that https://github.com/GPGTools/MacGPG2/blob/dev/patches/gnupg/scdaemon_shared-access.patch seems to change every now and then with newer GPG releases) or does that not work for this package?

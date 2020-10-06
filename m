From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QA ISO images
Date: Tue, 06 Oct 2020 21:12:52 +0000
Message-ID: <99648.c704555703@nixpkgs.nixlore.dev>
In-Reply-To: <99648@nixpkgs.nixlore.dev>
References: <99648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99648#issuecomment-704555703
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I did a successful installation from USB using a Plasma5 ISO. Didn't test it very systematically but the desktop environment and wireless (nmcli) seemed to work fine.

The only issue was that the initrd couldn't mount the root filesystem automatically because I didn't label the USB stick, but I think that's a long-standing issue.

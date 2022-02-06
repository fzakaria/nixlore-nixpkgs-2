From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix MTP support on KDE Plasma and Dolphin
Date: Sun, 06 Feb 2022 14:46:38 +0000
Message-ID: <155405.c1030847025@nixpkgs.nixlore.dev>
In-Reply-To: <155405@nixpkgs.nixlore.dev>
References: <155405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155405#issuecomment-1030847025
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: Actually, dont create a new issue. Instead post the information in this issue https://github.com/NixOS/nixpkgs/issues/145824

~~Firstly, would you mind creating a separate issue for this and linking it in a comment below?~~ (a PR isnt the right place to discuss this).

In it, I think you should see what messages are produced in the journal. Specifically, plug the device in and then copy the relevant journal messages by running `journalctl --since="5m" --no-pager | <your favorite editor>`. You should be looking for a message about a new usb device similar to those I posted above.

And of course, put in all the information which the issue template asks (if possible).

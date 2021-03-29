From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/g810-led: init
Date: Mon, 29 Mar 2021 23:23:00 +0000
Message-ID: <92124.c809789778@nixpkgs.nixlore.dev>
In-Reply-To: <92124@nixpkgs.nixlore.dev>
References: <92124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92124#issuecomment-809789778
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing because I am not using the module anymore and don't have the time to maintain it.

To save anyone who wants to pick up this PR some debugging:
When plugging a keyboard into a USB hub there's an issue caused by the udev rules using `SUBSYSTEMS=="usb"` for detecting the keyboard and causes it to flicker for a few seconds after plugging it in.

AFAIK this should be fixable by simply removing the lines.

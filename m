From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: timeshift (System restore tool for Linux)
Date: Thu, 10 Jun 2021 13:55:52 +0000
Message-ID: <89348.c858644750@nixpkgs.nixlore.dev>
In-Reply-To: <89348@nixpkgs.nixlore.dev>
References: <89348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89348#issuecomment-858644750
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK, this snapshot tool is commonly seen in Debian-based distros, and the Ubuntu and Linux Mint encourage users to use it.

Remaining issues:

*   The "periodic snapshot" functionality requires crontab access from superuser. This is not enabled by deafult, and can be disabled at run time. If we want to have it on NixOS, it may require special patches and a NixOS module.

*   `timeshift-gtk` expects `/etc/timeshift/timeshift.json` to exist before it starts. I'm not sure how other packages manage that.

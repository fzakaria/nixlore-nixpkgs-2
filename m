From: "dnaq" <dnaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb 4.2 does not start correctly (with unifi-controller)
Date: Mon, 17 Apr 2023 18:36:57 +0000
Message-ID: <224201.c1511888362@nixpkgs.nixlore.dev>
In-Reply-To: <224201@nixpkgs.nixlore.dev>
References: <224201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224201#issuecomment-1511888362
X-GitHub-Login: dnaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround no longer seems to work as well, mongodb never starts when started by the UniFi controller.

Looking at the logs it seems like UniFi tries to start mongo with the flag `--nohttpinterface` which seems to have been removed. Not sure if this is the cause of the issue or if it's something else.

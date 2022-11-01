From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS containers ignore macAddress settings for virtual interfaces if systemd is not used
Date: Tue, 01 Nov 2022 15:28:26 +0000
Message-ID: <198636.c1298705733@nixpkgs.nixlore.dev>
In-Reply-To: <198636@nixpkgs.nixlore.dev>
References: <198636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198636#issuecomment-1298705733
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it's a good idea to add an assertion and fail the build when the improper flag combination occurs?

> why would someone care about this in a container

Because stable container IP addresses are very convenient.

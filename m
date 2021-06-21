From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netdata: cloud connection issues
Date: Mon, 21 Jun 2021 04:37:41 +0000
Message-ID: <127375.c864720924@nixpkgs.nixlore.dev>
In-Reply-To: <127375@nixpkgs.nixlore.dev>
References: <127375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127375#issuecomment-864720924
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead of patching that path, my PR removes the line that removes the sbin directory that contains the netdatacli command.

ah right - that's not really standard nixpkgs behavior I think, but your PR got approved so maybe not :)

> pem permissions

I tried and if the cli tool is working it reads the config and knows the user. In my case it was not working yet so you have to run it as root and then fix the permissions

> manual also contains these settings, so maybe they should be made the default.

yes I agree, we're a journald distro. The manual could show the reverse setting.
Ideally the 3 log types are tagged differently in journald but I think that would require support from netdata

From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The protonvpn-cli reconnect service fails on start
Date: Mon, 01 Aug 2022 19:36:16 +0000
Message-ID: <182071.c1201629719@nixpkgs.nixlore.dev>
In-Reply-To: <182071@nixpkgs.nixlore.dev>
References: <182071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182071#issuecomment-1201629719
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this is something I might not be able to answer, specially because before this issue I was not aware the application had a service file. But from what I understand, what I just did was replacing the execution path from the ExecStart (which was using a Python environment without the necessary dependencies) with the one from the wrapped script (which does contain Python with the necessary dependencies, in this case, `python-dbus`). And from what I have tested so far, the service starts/stops when connecting/disconnecting. So not much has been changed functionally.

I will close the issue as you have indicated it has been solved, but feel free to add more info in case you see anything wrong.

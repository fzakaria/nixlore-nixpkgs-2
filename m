From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpd: startWhenNeeded doesn't work in 22.05 release
Date: Tue, 31 May 2022 16:52:41 +0000
Message-ID: <175478.c1142382461@nixpkgs.nixlore.dev>
In-Reply-To: <175478@nixpkgs.nixlore.dev>
References: <175478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175478#issuecomment-1142382461
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm I have the exact same problem. I just performed the upgrade.
From the output of `ss` it seems no other services are listening on that port, so I don't know what's up with the `Address already in use` message.

From: "ymrtech" <ymrtech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfortivpn: 1.20.2 -> 1.20.3
Date: Fri, 12 May 2023 14:42:25 +0000
Message-ID: <230687.c1545855171@nixpkgs.nixlore.dev>
In-Reply-To: <230687@nixpkgs.nixlore.dev>
References: <230687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230687#issuecomment-1545855171
X-GitHub-Login: ymrtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks @peterhoeg, I tried what you suggested by pinning the commit and the .pid error goes away but I still receive the error "Peer refused to agree to his IP address"
Would this be a PPP problem or openfortivpn issue?

This is a new minimal nixos vm so nothing fancy going on that I could forsee causing problems.
```
DEBUG:  if_config: not ready yet...
DEBUG:  Got Address: 10.10.*.*
ERROR:  Timed out waiting for the ppp interface to be UP.
Hangup (SIGHUP)
Modem hangup
Connection terminated.
DEBUG:  waitpid: pppd exit status code 16
```

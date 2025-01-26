From: "abiriadev" <abiriadev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [package request]: NordVPN
Date: Sun, 26 Jan 2025 15:55:08 +0000
Message-ID: <101864.c2614482555@nixpkgs.nixlore.dev>
In-Reply-To: <101864@nixpkgs.nixlore.dev>
References: <101864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101864#issuecomment-2614482555
X-GitHub-Login: abiriadev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Randomly found this on a reddit thread. Works out of the box.
> 
> https://gist.github.com/myypo/31c52196f7987ef62f54092cb07aefd7

For anyone who reached here after a bunch of googling, please note that the mentioned Gist's deb url has been broken since Nordvpn changed the url structure like this:

```diff
- "https://repo.nordvpn.com/deb/nordvpn/debian/pool/main/nordvpn/nordvpn_${version}_amd64.deb";
+ "https://repo.nordvpn.com/deb/nordvpn/debian/pool/main/n/nordvpn/nordvpn_${version}_amd64.deb";
```

Except that, it works pretty well.

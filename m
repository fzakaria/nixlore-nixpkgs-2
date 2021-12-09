From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A list of packages that grep for "python2"
Date: Thu, 09 Dec 2021 11:19:54 +0000
Message-ID: <148779.c989760388@nixpkgs.nixlore.dev>
In-Reply-To: <148779@nixpkgs.nixlore.dev>
References: <148779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148779#issuecomment-989760388
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`spidermonkey_68` can only be dropped after we've updated to the next `libproxy` release, which includes https://github.com/libproxy/libproxy/pull/161

We'll also need to figure out what to do about `mediatomb`, but upstream seems dead for some years and idk if anyone still uses it. cc @Phreedom

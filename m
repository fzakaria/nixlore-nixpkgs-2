From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.dbus does not compile with x11Support = true
Date: Thu, 25 Mar 2021 14:34:22 +0000
Message-ID: <103279.c806861599@nixpkgs.nixlore.dev>
In-Reply-To: <103279@nixpkgs.nixlore.dev>
References: <103279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103279#issuecomment-806861599
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue with libX11 seems partially solved. I'm now getting
```
checking for X... libraries , headers 
```
but the linker still can't find the libraries. The fix in #103443 works but it's kind of a hack.

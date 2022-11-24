From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_=F0=9F=A6=9D_NixOS_22.11_-_Feature_Freeze_&_Release_Blocker?= =?utf-8?q?s?=
Date: Thu, 24 Nov 2022 14:44:52 +0000
Message-ID: <194208.c1326544954@nixpkgs.nixlore.dev>
In-Reply-To: <194208@nixpkgs.nixlore.dev>
References: <194208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194208#issuecomment-1326544954
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can someone decide if #195710 can be considered a blocker?
> 
> I don't think it should be.

Why? It's a pretty serious issue. See also https://github.com/NixOS/nixpkgs/issues/193646.

As I understand, OpenSSL has deprecated old ciphers and signatures that rely on SHA1 (which is insecure) and this obviously causes authentication failures with old APs and from vendors that haven't been updating their TLS in like forever.

It could leave people without internet connection or lock them out of their machine. It should at least be documented in the release notes as a backward incompatibility.

EDIT: Oops, I somehow mixed up https://github.com/NixOS/nixpkgs/issues/138435 with that one. The problem still stands, though.

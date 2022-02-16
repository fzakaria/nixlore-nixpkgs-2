From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: init at 5.4.0
Date: Wed, 16 Feb 2022 09:59:35 +0000
Message-ID: <160102.c1041313457@nixpkgs.nixlore.dev>
In-Reply-To: <160102@nixpkgs.nixlore.dev>
References: <160102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160102#issuecomment-1041313457
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It somehow doesn't respect `CMAKE_BIN_DIR` on Darwin.

Update:
They happen to be hard-coded in the source when Mac is encountered. :open_mouth: 
https://github.com/xrootd/xrootd/blob/master/cmake/XRootDOSDefs.cmake#L104-L108

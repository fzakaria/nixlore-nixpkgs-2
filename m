From: "larsr" <larsr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackage.stack ghci linking fails with missing symbol _dl_fatal_printf
Date: Fri, 16 Apr 2021 10:12:58 +0000
Message-ID: <118693.c821072222@nixpkgs.nixlore.dev>
In-Reply-To: <118693@nixpkgs.nixlore.dev>
References: <118693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118693#issuecomment-821072222
X-GitHub-Login: larsr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl I'm not convinced this is a haskell bug.  It seems more related to how libc is built, don't you think? Can you help me add/find the right tag to add to alert the right people?  Thanks!

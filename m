From: "larsr" <larsr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackage.stack ghci linking fails with missing symbol _dl_fatal_printf
Date: Fri, 30 Apr 2021 06:42:30 +0000
Message-ID: <118693.c829878647@nixpkgs.nixlore.dev>
In-Reply-To: <118693@nixpkgs.nixlore.dev>
References: <118693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118693#issuecomment-829878647
X-GitHub-Login: larsr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the detailed comment! 

So, since `stack` pulls down compiled binaries that don't play well with `nix`, one should run `stack` with the `--nix` flag.  Thx!

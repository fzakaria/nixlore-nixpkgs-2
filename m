From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [UPDATE] vim-go causes `nixos-rebuild switch --upgrade` error
Date: Sat, 09 Apr 2022 00:59:40 +0000
Message-ID: <167780.c1093541524@nixpkgs.nixlore.dev>
In-Reply-To: <167780@nixpkgs.nixlore.dev>
References: <167780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167780#issuecomment-1093541524
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vim-go pulls in golint and there was bug in the checkPhase that caused golint to fail to build, should be fixed by #167912 that is now in staging.

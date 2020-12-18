From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Integer comparison bug with /bin/sh in nix-build
Date: Fri, 18 Dec 2020 16:42:44 +0000
Message-ID: <107145.c748196596@nixpkgs.nixlore.dev>
In-Reply-To: <107145@nixpkgs.nixlore.dev>
References: <107145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107145#issuecomment-748196596
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is expected as /bin/sh is provided by busybox in sandboxed build, but in host filesystem it is bash.

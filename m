From: "jkozak" <jkozak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild with remote target fails due to lack of valid signature
Date: Fri, 01 Apr 2022 16:51:51 +0000
Message-ID: <159082.c1086132319@nixpkgs.nixlore.dev>
In-Reply-To: <159082@nixpkgs.nixlore.dev>
References: <159082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159082#issuecomment-1086132319
X-GitHub-Login: jkozak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same problem which I worked around by using `--target-host root@host` rather than `--use-remote-sudo`.

Unfortunately that revealed another problem which I'll report in a separate issue.

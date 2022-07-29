From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpick: ensure Gsettings schemas are available
Date: Fri, 29 Jul 2022 01:11:22 +0000
Message-ID: <183535.c1198783443@nixpkgs.nixlore.dev>
In-Reply-To: <183535@nixpkgs.nixlore.dev>
References: <183535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183535#issuecomment-1198783443
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although I was able to build this fine initially, after pointing my nixos configuration at this branch via an overlay, I'm finding that `nixos-rebuild` is running out of memory and being killed.

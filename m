From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildLayeredImage has surprising behaviour wrt. symlink paths on different backends
Date: Fri, 18 Dec 2020 06:59:25 +0000
Message-ID: <107021.c747908769@nixpkgs.nixlore.dev>
In-Reply-To: <107021@nixpkgs.nixlore.dev>
References: <107021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107021#issuecomment-747908769
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't seem to reproduce this with Dockerfiles. I suspect it does some logic to avoid having symlink breakage across layers, but I haven't checked the source. Maybe we should do the same.

From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSEnv provides no security boundary for bottles
Date: Thu, 08 Jun 2023 11:12:09 +0000
Message-ID: <236590.c1582389492@nixpkgs.nixlore.dev>
In-Reply-To: <236590@nixpkgs.nixlore.dev>
References: <236590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236590#issuecomment-1582389492
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, so I thought a simple workaround is expose some interfaces so that the user can override the bwrap args. It's less convenient than the protal but at least works.

A better approch may be implementing something similiar to https://github.com/nixpak/nixpak.

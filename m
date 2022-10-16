From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.netbsd.install failing on staging-next
Date: Sun, 16 Oct 2022 16:39:48 +0000
Message-ID: <195986.c1280005448@nixpkgs.nixlore.dev>
In-Reply-To: <195986@nixpkgs.nixlore.dev>
References: <195986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195986#issuecomment-1280005448
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we should add back the fts input, with a comment saying to
check pkgsMusl.netbsd.install before removing it again?

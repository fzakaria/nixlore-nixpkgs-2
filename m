From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap: point bootstrap sources to tarballs.nixos.org
Date: Thu, 15 Jun 2023 04:05:48 +0000
Message-ID: <232576.c1592318781@nixpkgs.nixlore.dev>
In-Reply-To: <232576@nixpkgs.nixlore.dev>
References: <232576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232576#issuecomment-1592318781
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to say it is kind of a bummer that we still end up embedding a "magic hash" of some Hydra build.  I was kinda hoping the minimal-bootstrap would let us avoid doing that.

Of course, it's less-bad since that Hydra build contains no binaries, but still...

From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: fix nix-shell eval w/nixUnstable
Date: Fri, 19 Nov 2021 13:29:06 +0000
Message-ID: <97807.c974073868@nixpkgs.nixlore.dev>
In-Reply-To: <97807@nixpkgs.nixlore.dev>
References: <97807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97807#issuecomment-974073868
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just upgraded to nix 2.4 stable and found this issue when trying to reproduce a nixpkgs 20.03 build (from before the backport patch).

It is quite unfortunate that with nix >= 2.4, you cannot reproduce old builds at all now, because they don't evaluate, breaking the reproducibility story.

Is there something that could be done in `nix` to make that possible?

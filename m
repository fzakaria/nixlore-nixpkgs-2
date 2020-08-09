From: "Stekke" <Stekke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/redmine mercurial integration is broken
Date: Sun, 09 Aug 2020 11:36:22 +0000
Message-ID: <94949.c671041016@nixpkgs.nixlore.dev>
In-Reply-To: <94949@nixpkgs.nixlore.dev>
References: <94949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94949#issuecomment-671041016
X-GitHub-Login: Stekke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created a draft PR for this, which I verified fixes this issue.
Though I don't know if we really want to carry around a patch ourselves until upstream fixes things...
The current mercurial <-> redmine situation can't really get any worse, and I don't think this patch can break anything else.
But it might also be worth it to wait for a proper fix from upstream.

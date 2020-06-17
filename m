From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: fix manual build -- blocks nixpkgs-unstable
Date: Wed, 17 Jun 2020 21:08:20 +0000
Message-ID: <90689.c645625723@nixpkgs.nixlore.dev>
In-Reply-To: <90689@nixpkgs.nixlore.dev>
References: <90689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90689#issuecomment-645625723
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cole-h thanks!

> Does nix-build doc fail with current master

It did. With this PR being merged, the nixpkgs manual builds fine for me.

> if so is it possible that ofBorg could check against this?

It should(tm) be possible, but I don't know ofborg's internals. Probably open an issue in NixOS/ofborg?

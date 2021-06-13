From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker: increase inotify user instances
Date: Sun, 13 Jun 2021 18:09:52 +0000
Message-ID: <112472.c860249851@nixpkgs.nixlore.dev>
In-Reply-To: <112472@nixpkgs.nixlore.dev>
References: <112472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112472#issuecomment-860249851
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `5.13`, this might be a non issue if we did the right thing.

- https://github.com/torvalds/linux/commit/ac7b79fd190b02e7151bc7d2b9da692f537657f3
- https://github.com/torvalds/linux/commit/92890123749bafc317bbfacbe0a62ce08d78efb7

From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: correct location of cache directory
Date: Thu, 28 Jan 2021 20:52:15 +0000
Message-ID: <99579.c769383415@nixpkgs.nixlore.dev>
In-Reply-To: <99579@nixpkgs.nixlore.dev>
References: <99579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99579#issuecomment-769383415
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we have to take care of the now stale `/root/.cache/restic`? After this change, this is basically left to rot and consume unnecessarily diskspace…

And if so, what approach could be used to handle this?

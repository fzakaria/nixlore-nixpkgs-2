From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sublime-merge: support aarch64-linux
Date: Wed, 03 Aug 2022 18:15:08 +0000
Message-ID: <184024.c1204314391@nixpkgs.nixlore.dev>
In-Reply-To: <184024@nixpkgs.nixlore.dev>
References: <184024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184024#issuecomment-1204314391
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @povik.

@jtojnar Is there a specific reason you think the hash parameter per platform approach that Sublime Text takes is better than passing an attrset with keys based on the system? I personally don't see any advantages. (In fact, it may be better to switch Sublime Text to pass an attrset, IMO.)

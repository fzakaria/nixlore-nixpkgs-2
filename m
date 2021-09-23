From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discourse: use ghostscript-fonts for letter avatars
Date: Thu, 23 Sep 2021 12:47:49 +0000
Message-ID: <138823.c925781415@nixpkgs.nixlore.dev>
In-Reply-To: <138823@nixpkgs.nixlore.dev>
References: <138823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138823#issuecomment-925781415
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discourse uses this match for the file extensions of images to be optimized: `/\A(jpe?g|png|ico|gif|webp)\z/i` and doesn't seem to check the file's signature, so given an accepted file extension, you can probably feed it postscript. Not sure if this actually makes it vulnerable to postscript based attacks, though.

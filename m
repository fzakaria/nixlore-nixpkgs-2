From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xeus-cling: init at 0.15.3
Date: Thu, 16 Nov 2023 05:04:22 +0000
Message-ID: <244777.c1813795138@nixpkgs.nixlore.dev>
In-Reply-To: <244777@nixpkgs.nixlore.dev>
References: <244777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244777#issuecomment-1813795138
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I just rebased on `master`. The problem is that Nixpkgs now has version 3 of the `argparse` dependency, while this package needs ~2.9.

I added a commit to accomplish this, but I'm not sure if this is how it's normally done.

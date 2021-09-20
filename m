From: "erincandescent" <erincandescent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: mount /etc in the sandbox
Date: Mon, 20 Sep 2021 07:47:49 +0000
Message-ID: <138562.c922700908@nixpkgs.nixlore.dev>
In-Reply-To: <138562@nixpkgs.nixlore.dev>
References: <138562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138562#issuecomment-922700908
X-GitHub-Login: erincandescent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I ended up chasing symlinks. I think those plus `/etc/static` is sufficient, but I'm not convinced that those are sufficient (e.g. is tzdata needed?) and the risk of mounting /etc seems fairly low

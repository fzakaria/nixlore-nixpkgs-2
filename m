From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolbox: init at 0.0.99
Date: Thu, 17 Feb 2022 08:49:25 +0000
Message-ID: <110473.c1042707735@nixpkgs.nixlore.dev>
In-Reply-To: <110473@nixpkgs.nixlore.dev>
References: <110473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110473#issuecomment-1042707735
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing as the author stopped using `nix`. Thanks for working on this @mjlbach.

If people want to see this packaged here I'd suggest working with upstream on making this a static binary (they have an open issue for this), that should resolve the last hurdle in getting this packaged.

If someone really wants to try hacking around the `glibc` store path issue in the meantime you can open a PR and we can take a look but TBH I'm not really in favour of having a complex and/or fragile workaround for this.

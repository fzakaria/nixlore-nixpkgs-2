From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland-logout: init at 1.4
Date: Tue, 05 Sep 2023 17:56:39 +0000
Message-ID: <253437.c1707059028@nixpkgs.nixlore.dev>
In-Reply-To: <253437@nixpkgs.nixlore.dev>
References: <253437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253437#issuecomment-1707059028
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wegank why homepage -> website? [Website is not a documented meta attribute](https://nixos.org/manual/nixpkgs/unstable/#sec-standard-meta-attributes).

What I've done is website -> homepage. The PR also had `meta.licenses`, which is not a valid attribute.

> Also, wouldn't it be easier to just wait until RFC 101 gets merged, and the whole codebase gets autoformatted before we try to enforce rules like spaces in lists.

Reverted.

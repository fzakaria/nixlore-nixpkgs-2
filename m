From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage-env: remove xorg.libxshmfence
Date: Wed, 01 Mar 2023 08:45:38 +0000
Message-ID: <194230.c1449585959@nixpkgs.nixlore.dev>
In-Reply-To: <194230@nixpkgs.nixlore.dev>
References: <194230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194230#issuecomment-1449585959
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used nixpkgs-review with `--checkout commit`, so it builds the branch at the state of commit und not merged the current staging into it. This way it downloaded 435 packages instead of building them.

So this change looks good. It should only cause issues if any other AppImage relies implicitly on the removed dependency.

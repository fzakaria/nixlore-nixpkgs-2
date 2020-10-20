From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update unstable version naming conventions
Date: Tue, 20 Oct 2020 18:43:56 +0000
Message-ID: <100833.c713062586@nixpkgs.nixlore.dev>
In-Reply-To: <100833@nixpkgs.nixlore.dev>
References: <100833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100833#issuecomment-713062586
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We need to distinguish them because otherwise, `nix-env` might upgrade to the unstable package.

At least for me, that's the whole point.  If I run `nix-env -f'<nixpkgs>' -iA nixUnstable`, then I want the unstable version of nix, not the stable one.

(I know about `nix-env -u`, of course.  But I typically use `nix-env` to install custom patched versions, e.g. where the PR hasn't hit the channels yet.  Using `nix-env -u` would completely defeat this purpose.)

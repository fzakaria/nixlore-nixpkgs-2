From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] streamdeck-ui: 2.0.6 -> 3.0.1
Date: Thu, 10 Aug 2023 20:52:49 +0000
Message-ID: <247618.c1673902936@nixpkgs.nixlore.dev>
In-Reply-To: <247618@nixpkgs.nixlore.dev>
References: <247618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247618#issuecomment-1673902936
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`streamdeck-ui` builds fine on this branch, which is based on `master` (unstable). This PR just can't merge yet because it breaks the build for another package.

If you rebased this PR on another branch, then there's probably a dependency on `master`/unstable that you're missing.

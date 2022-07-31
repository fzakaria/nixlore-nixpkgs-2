From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove myself as a maintainer
Date: Sun, 31 Jul 2022 12:02:09 +0000
Message-ID: <183103.r1056557542@nixpkgs.nixlore.dev>
In-Reply-To: <183103@nixpkgs.nixlore.dev>
References: <183103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183103#pullrequestreview-1056557542
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please order the commits so that removing yourself from the package comes before removing yourself from maintainer-list.nix, or else eval breaks. (git bisect pet peeve of mine.)

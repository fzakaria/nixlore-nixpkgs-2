From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove self from maintainer-list.nix
Date: Sat, 01 Apr 2023 14:12:59 +0000
Message-ID: <223527.c1492982666@nixpkgs.nixlore.dev>
In-Reply-To: <223527@nixpkgs.nixlore.dev>
References: <223527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223527#issuecomment-1492982666
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please rebase: remove the merge commit and order the commits so that you remove yourself from packages first, then remove yourself from the maintainers list. (Opposite order breaks eval for the intermediate commit / breaks git bisect.)

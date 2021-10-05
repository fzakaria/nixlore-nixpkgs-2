From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Libraries_built_with_GHCJS_aren=E2=80=99t_registered_in_nix?= =?utf-8?q?-shell?=
Date: Tue, 05 Oct 2021 09:06:58 +0000
Message-ID: <140583.c934215593@nixpkgs.nixlore.dev>
In-Reply-To: <140583@nixpkgs.nixlore.dev>
References: <140583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140583#issuecomment-934215593
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, it needs to be `ghcjs-pkg list` apparently (wonder if cabal is also making this mistake?).

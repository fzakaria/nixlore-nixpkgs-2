From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_agda_2.6.3_=E2=86=92_2.6.4?=
Date: Mon, 09 Oct 2023 16:44:04 +0000
Message-ID: <259572.c1753339265@nixpkgs.nixlore.dev>
In-Reply-To: <259572@nixpkgs.nixlore.dev>
References: <259572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259572#issuecomment-1753339265
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it should not necessarily. If everything goes well, the agda libraries still compile after an agda update, and nothing is blocked. Worst case, some agda libraries don't compile, and will be marked broken. Then people can fix them independently of haskell updates.

In https://github.com/NixOS/nixpkgs/pull/213896#issuecomment-1424078194 I meant that it's a good idea to find out early if the agda packages are all fit for the new agda version, and therefore it's a good idea to make a branch with a new agda version and test them. That way, we don't have to mark agda libraries as broken when agda is updated. But I wouldn't merge such a PR ahead of haskell updates if it's not necessary.

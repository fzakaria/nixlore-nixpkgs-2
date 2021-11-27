From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [21.11] nixStable: 2.4 -> 2.3.16
Date: Sat, 27 Nov 2021 03:48:27 +0000
Message-ID: <147511.c980496062@nixpkgs.nixlore.dev>
In-Reply-To: <147511@nixpkgs.nixlore.dev>
References: <147511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147511#issuecomment-980496062
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The https://github.com/NixOS/nix/issues link in release note doesn't work.

If the revert has been decided, I guess at least things like 90c1cdd93f4f1e68a70a9bc8ad0185fc97be5923 and fd4390146e2ccb043bbb0a07c1cd89fe01ee1315 also needs to be reverted to build nixpkgs-lib-tests, and maybe other changes made in #144197 like 58a9cca8cdc8072634e42895c360bb0a49da79ca also needs revert?

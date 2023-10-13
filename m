From: "trivialfis" <trivialfis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xgboost 2.0.0 fails on darwin
Date: Fri, 13 Oct 2023 09:38:16 +0000
Message-ID: <257752.c1761220261@nixpkgs.nixlore.dev>
In-Reply-To: <257752@nixpkgs.nixlore.dev>
References: <257752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257752#issuecomment-1761220261
X-GitHub-Login: trivialfis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @nviets , is it possible that you can help run a build with macos+nix using the [latest 2.0 branch](https://github.com/dmlc/xgboost/tree/release_2.0.0) of xgboost when you are available? I can't be certain that we have workaround all issues related to apple clang, for instance, I don't know what's the cause of https://github.com/dmlc/xgboost/issues/9667 . Would be great if I can confirm it's working on nix mac before making a new release.

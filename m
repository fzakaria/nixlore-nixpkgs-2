From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quick-lint-js: support cross compiling
Date: Sat, 23 Sep 2023 22:21:21 +0000
Message-ID: <224306.c1732421942@nixpkgs.nixlore.dev>
In-Reply-To: <224306@nixpkgs.nixlore.dev>
References: <224306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224306#issuecomment-1732421942
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the patch:
* Rebased onto master.
* Reframed the commit message. Cross compiling worked when I made the patch (quick-lint-js 2.12), but it's broken on master (quick-lint-js 2.15). The commit message used to talk about the upcoming 2.13 release, but now it talks about fixing cross compilation.
* Switched from manual `install` to `cmake --install`. (This was a TODO comment in the original patch.)
* Used `passthru` for `build-tools` per @Artturin's recommendation. 
* Re-ran testing.

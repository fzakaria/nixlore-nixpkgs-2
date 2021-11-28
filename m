From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] haskellPackages: improve LLVM handling for GHC
Date: Sun, 28 Nov 2021 22:27:20 +0000
Message-ID: <147260.c981163921@nixpkgs.nixlore.dev>
In-Reply-To: <147260@nixpkgs.nixlore.dev>
References: <147260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147260#issuecomment-981163921
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like we [used to delete the version constraint on `ShellCheck`](https://github.com/NixOS/nixpkgs/commit/f3f84855e8fa9b190a14f49c5c6db9e816e72c10#diff-761c52eee41fac26653a0540d5ce647485105ab241ecdd5aeda45bfb5c6311c1R38) coming from stackage.

Knew it used to be around somewhere, thanks for finding it.

> Since we do have the latest version of every package available, there should be nothing stopping us from using them for the top level packages (except for XMonad which is a bit tricky) with a bit of manual effort.

`ShellCheck` does have a top level package that installs `justStaticExecutables haskellPackages.ShellCheck` and docs/manpage.

PR: https://github.com/NixOS/nixpkgs/pull/147780

From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovide fails to build on `aarch64-darwin`
Date: Fri, 12 Nov 2021 15:04:08 +0000
Message-ID: <145523.c967184646@nixpkgs.nixlore.dev>
In-Reply-To: <145523@nixpkgs.nixlore.dev>
References: <145523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145523#issuecomment-967184646
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build of `skia-bindings v0.40.2` rust crate is looking for `xcrun` which is not present. Usually adding `xcbuild` to `buildInputs` does the trick, but doing simply that did not help in this particular case.

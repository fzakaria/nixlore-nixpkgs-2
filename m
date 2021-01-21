From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang, cc-wrapper: Move `--gcc-toolchain` logic into CC wrapper
Date: Thu, 21 Jan 2021 04:50:00 +0000
Message-ID: <110251.c764305708@nixpkgs.nixlore.dev>
In-Reply-To: <110251@nixpkgs.nixlore.dev>
References: <110251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110251#issuecomment-764305708
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer Uh oh, I tried locally, and the clang multi tests failed. I think we need to chop up `useGccForLibs` into the cxx and everything-else cases to do this right. We might also figure out what about the `-B` and `-L` is really needed in addition to `--gcc-toolchain`.

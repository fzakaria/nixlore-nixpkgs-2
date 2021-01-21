From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang, cc-wrapper: Move `--gcc-toolchain` logic into CC wrapper
Date: Thu, 21 Jan 2021 03:14:28 +0000
Message-ID: <110251.c764204664@nixpkgs.nixlore.dev>
In-Reply-To: <110251@nixpkgs.nixlore.dev>
References: <110251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110251#issuecomment-764204664
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 It would be nice to get rid of gccForLibs top-level. It looks like swift is still using it unfortunately.

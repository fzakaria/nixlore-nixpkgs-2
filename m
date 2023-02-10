From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix Rust sysroot
Date: Fri, 10 Feb 2023 13:52:51 +0000
Message-ID: <215408.c1425841204@nixpkgs.nixlore.dev>
In-Reply-To: <215408@nixpkgs.nixlore.dev>
References: <215408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215408#issuecomment-1425841204
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt I am not totally sure myself but I think an issue is that is baked from a single `rustc`, so we aren't even the supporting the multiple `rustc`s we may have in Nixpkgs at a time correctly.

I think ideally yes we would have the test, but we would also have the IFD part as some sort of maintainer script that can be run to regenerate the thing as needed.

Good question :)

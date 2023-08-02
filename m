From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: add a section about including patches
Date: Wed, 02 Aug 2023 12:34:46 +0000
Message-ID: <246766.c1662130502@nixpkgs.nixlore.dev>
In-Reply-To: <246766@nixpkgs.nixlore.dev>
References: <246766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246766#issuecomment-1662130502
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should also apply for modifications of the original source code with i.e. `sed` or `substituteInPlace` which is similar to a patch. Furthermore, any modification or substitution of the upstream build process must also be documented in a similar way.

Additionally, if `fetchpatch` is not being used and the patch is committed to nixpkgs instead, the patch must indicate who is the original author, the original source, who modified it and under which license the patch is released if it is not the same as nixpkgs itself.

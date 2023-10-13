From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiofile: fix build with clang 16
Date: Fri, 13 Oct 2023 14:47:24 +0000
Message-ID: <259300.r1676664003@nixpkgs.nixlore.dev>
In-Reply-To: <259300@nixpkgs.nixlore.dev>
References: <259300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259300#pullrequestreview-1676664003
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the issue on x86_64-darwin. However, I can't reproduce the failure on x86_64-linux.
Any idea why that might be? I would assume Clang 16 on Linux still defaults to C++17?

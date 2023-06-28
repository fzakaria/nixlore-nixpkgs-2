From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add SerenityOS as target
Date: Wed, 28 Jun 2023 08:51:58 +0000
Message-ID: <186484.c1611021641@nixpkgs.nixlore.dev>
In-Reply-To: <186484@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484#issuecomment-1611021641
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, upstreaming is ideal, but complicated. It's easy enough to patch an LLVM release but patching their master branch and waiting for the next release can take a while. Maybe the platform only wants to support building with GCC and not LLVM. These are the sorts of thing that blocked Genode support.

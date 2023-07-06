From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: fetch submodules in parallel
Date: Thu, 06 Jul 2023 13:48:06 +0000
Message-ID: <238733.c1623714250@nixpkgs.nixlore.dev>
In-Reply-To: <238733@nixpkgs.nixlore.dev>
References: <238733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238733#issuecomment-1623714250
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or the worst case scenario would be us reverting this PR and making the new implementation an opt-in, which suffers the poor discoverability as fetchpatch2 does.

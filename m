From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: pie for darwin builds
Date: Mon, 21 Aug 2023 10:02:06 +0000
Message-ID: <249722.c1686029194@nixpkgs.nixlore.dev>
In-Reply-To: <249722@nixpkgs.nixlore.dev>
References: <249722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249722#issuecomment-1686029194
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only serious problem, as always, is: I have no means to test this.

Since you are proposing a global flag for Darwin builds, at least the current 30 packages that use Zig should be tested.

The other not so obvious problem is: can this be set to other platforms besides Darwin? And it requires anything else, say, special flags for libc building?

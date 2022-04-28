From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocm-runtime: 5.0.1 -> 5.1.0
Date: Thu, 28 Apr 2022 16:19:29 +0000
Message-ID: <166562.c1112404346@nixpkgs.nixlore.dev>
In-Reply-To: <166562@nixpkgs.nixlore.dev>
References: <166562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166562#issuecomment-1112404346
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AMD isn't great at writing changelogs or release notes, but there is nothing that suggests any changes NixOS needs to care about.

I have done light testing of this, but I'm not sure how to comprehensively test ROCm upgrades because they are spread over multiple PRs (8 for this one).  I can confirm that with this updated rocm-runtime, `clinfo` no longer segfaults (which is a known problem with ROCm 5.0.1).

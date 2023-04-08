From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir-ls: rename elixir_ls to elixir-ls
Date: Sat, 08 Apr 2023 10:01:08 +0000
Message-ID: <224802.c1500851264@nixpkgs.nixlore.dev>
In-Reply-To: <224802@nixpkgs.nixlore.dev>
References: <224802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224802#issuecomment-1500851264
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately the fix at #222687 was not back-ported. And I failed to mention to it. So an expected non-breaking change ended up (temporarily) breaking this for stable. Stable will be fixed when #222687 is back-ported. Whoever can back-port #222687 to stable should do it, IMO.

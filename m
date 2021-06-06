From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Mix release closure size
Date: Sun, 06 Jun 2021 08:50:08 +0000
Message-ID: <125885.c855363557@nixpkgs.nixlore.dev>
In-Reply-To: <125885@nixpkgs.nixlore.dev>
References: <125885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125885#issuecomment-855363557
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you be able to make the `dontStrip` change to `buildRebar3` as part of this PR (since packages built by it might end up as dependencies of `mixRelease` derivations), and I can make a separate PR to fix `rebar3Relx` (since its output goes to `rel`, I think we will need to override `stripDebugList`)?

From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixUnstable: pre20210326_dd77f71 -> pre20210429_d15a196
Date: Fri, 30 Apr 2021 15:03:11 +0000
Message-ID: <121263.c830156759@nixpkgs.nixlore.dev>
In-Reply-To: <121263@nixpkgs.nixlore.dev>
References: <121263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121263#issuecomment-830156759
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if we want to upgrade if the tests didn't fully run https://github.com/NixOS/nix/runs/2470165209

That test is a know flaky test (see for example https://github.com/NixOS/nix/runs/2419910217 for another instance of it failing on master).

I’ve updated hydra too to catch-up with the Nix update. The dydisnix failure seems unrelated − the failure comes from `libnixxml` which doesn’t depend on `nixUnstable`

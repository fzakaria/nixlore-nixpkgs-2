From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: build with `MOZ_REQUIRE_SIGNING = ""`
Date: Tue, 08 Nov 2022 04:05:29 +0000
Message-ID: <199134.c1306598518@nixpkgs.nixlore.dev>
In-Reply-To: <199134@nixpkgs.nixlore.dev>
References: <199134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199134#issuecomment-1306598518
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From the comments upstream, setting to `0` should work as well.

hmm, i read [this comment](https://gitlab.com/librewolf-community/browser/arch/-/issues/49#note_653838931) to mean that setting it to 0 *doesn’t* work and it specifically has to be set empty. but on reading that comment more closely, it’s actually ambiguous…

well i’ll recompile with 0 and see what happens

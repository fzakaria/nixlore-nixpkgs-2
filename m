From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkg-config: set pkg-config-rs-compatible env vars
Date: Sun, 20 Jul 2025 08:17:24 +0000
Message-ID: <196333.c3094280945@nixpkgs.nixlore.dev>
In-Reply-To: <196333@nixpkgs.nixlore.dev>
References: <196333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196333#issuecomment-3094280945
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will need to do some more testing with this — it turns out that Cargo cross compiles correctly without any workarounds even without this change, so I didn't catch that this wasn't actually doing anything!  Need to find another test case.

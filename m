From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitcoin: 0.20.1 -> 0.21.0 + allow build without wallet
Date: Sat, 16 Jan 2021 19:31:26 +0000
Message-ID: <106837.c761620245@nixpkgs.nixlore.dev>
In-Reply-To: <106837@nixpkgs.nixlore.dev>
References: <106837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106837#issuecomment-761620245
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak, can you squash `bitcoin: add sqlite to buildInputs (if wallet is enabled)` into `bitcoin: 0.20.1 -> 0.21.0`?
This makes it clear that this is a new requirement for `0.21.0`.

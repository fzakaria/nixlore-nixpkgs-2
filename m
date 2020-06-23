From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokei: 11.2.1 -> 12.0.3
Date: Tue, 23 Jun 2020 02:36:11 +0000
Message-ID: <91298.c647870633@nixpkgs.nixlore.dev>
In-Reply-To: <91298@nixpkgs.nixlore.dev>
References: <91298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91298#issuecomment-647870633
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the build right now, I also note that `cargo build` is run with a number of env vars set but `cargo test` isn't. That seems like a potential issue.

I'm rather surprised the PR didn't centralize the construction of the build command to ensure that `cargo test` is run identically to `cargo build` (modulo `checkType`).

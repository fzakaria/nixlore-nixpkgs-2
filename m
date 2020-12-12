From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc: host platform libraries missing when building cross-compiler
Date: Sat, 12 Dec 2020 06:37:39 +0000
Message-ID: <106712.c743713096@nixpkgs.nixlore.dev>
In-Reply-To: <106712@nixpkgs.nixlore.dev>
References: <106712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106712#issuecomment-743713096
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or actually https://github.com/rust-lang/rust/pull/76415 looks like it would explain the issue. I think we need to add the host platform to targets as well.

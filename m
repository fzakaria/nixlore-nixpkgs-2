From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add patches for many CVEs
Date: Sun, 25 Apr 2021 18:15:34 +0000
Message-ID: <120591.c826366317@nixpkgs.nixlore.dev>
In-Reply-To: <120591@nixpkgs.nixlore.dev>
References: <120591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120591#issuecomment-826366317
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got about halfway into backporting these fixes to 20.09's 5.1.0, but stopped because I'm not happy enough about them. It's one thing making them apply cleanly and compile, but there are very few tests (which we don't actually run for qemu) and I'm not confident our wider nixos tests even exercise half of the subsystems touched.

From: "GeopJr" <GeopJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] crystal: 1.2 -> 1.7
Date: Tue, 17 Jan 2023 22:07:21 +0000
Message-ID: <195606.c1386145750@nixpkgs.nixlore.dev>
In-Reply-To: <195606@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606#issuecomment-1386145750
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(At the time of writing this)

While I made the Crystal package use sdk 11 in an attempt to get rid of `was built for newer macOS version (10.12) than being linked (10.11)`, it seems to have actually fixed the x86_64 darwin issue and is currently running the compiler specs for it!

Unfortunately the `was built for newer macOS version (10.12) than being linked (10.11)` did not get fixed.

From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-22.05] zlib: add patch for CVE-2022-37434
Date: Sun, 07 Aug 2022 21:36:24 +0000
Message-ID: <185578.c1207489902@nixpkgs.nixlore.dev>
In-Reply-To: <185578@nixpkgs.nixlore.dev>
References: <185578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185578#issuecomment-1207489902
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Curious :thinking: 

*Ah* - and why did it not fail on unstable? Because we disabled curl's tests in #178869 except as `passthru.tests`

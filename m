From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.miniaudio: fix build on Darwin
Date: Sat, 28 May 2022 23:40:03 +0000
Message-ID: <175205.c1140344284@nixpkgs.nixlore.dev>
In-Reply-To: <175205@nixpkgs.nixlore.dev>
References: <175205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175205#issuecomment-1140344284
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds for me on aarch64-darwin once I also add `AudioToolbox` to `builtInputs`.

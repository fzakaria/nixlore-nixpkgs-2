From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: use libiconv on Darwin
Date: Tue, 14 Sep 2021 21:56:50 +0000
Message-ID: <137870.c919541094@nixpkgs.nixlore.dev>
In-Reply-To: <137870@nixpkgs.nixlore.dev>
References: <137870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137870#issuecomment-919541094
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is on macos 10.15. `libiconv` doesn't seem to get included in `nix-support/propagated-build-inputs` of `libxml2.dev`

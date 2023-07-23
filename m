From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.44.0 -> 1.46.0
Date: Sun, 23 Jul 2023 16:44:20 +0000
Message-ID: <244763.c1646887011@nixpkgs.nixlore.dev>
In-Reply-To: <244763@nixpkgs.nixlore.dev>
References: <244763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244763#issuecomment-1646887011
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is something we encountered on Tailscale's internal build system as well. We couldn't figure out what it was, all we could conclude is that something is broken in Nix's xcode wrapper :( We fixed our builds by not using Nix in darwin builds, which obviously doesn't help here.

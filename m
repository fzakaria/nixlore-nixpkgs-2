From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Sun, 28 Apr 2024 08:42:36 +0000
Message-ID: <188086.c2081394470@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#issuecomment-2081394470
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shameless plug: I wrote my own tool (https://github.com/michaeladler/extension-downloader) to manage browser extensions. It's not exactly the "nix way" of doing things (reproducible, pinned versions) but I realized that the "latest greatest" approach is usually what I want with browser extensions. Another benefit is that my solution isn't tied to the nix package manager which comes in handy if you also (have to) work with non-Nix systems.

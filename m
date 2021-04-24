From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-docs: when to prefer passthru.tests over installCheckPhase
Date: Sat, 24 Apr 2021 18:36:15 +0000
Message-ID: <119731.c826135632@nixpkgs.nixlore.dev>
In-Reply-To: <119731@nixpkgs.nixlore.dev>
References: <119731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119731#issuecomment-826135632
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is great improvement of the reference in the manual.

I finally came to document the best practices of how to create package test today: https://github.com/NixOS/nixpkgs/pull/120534

When that is merged, you should just add a minimal example that runs `tests.nix` and update the terms accordingly "package tests" instead of "Regular tests".

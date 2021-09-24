From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: add webroots to ReadWritePaths
Date: Fri, 24 Sep 2021 12:47:07 +0000
Message-ID: <139311.c926597331@nixpkgs.nixlore.dev>
In-Reply-To: <139311@nixpkgs.nixlore.dev>
References: <139311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139311#issuecomment-926597331
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixos test isn't failing on my computer[1] but is failing on ofborg. I'm confused, I don't understand what's happening.

I think that's about as far as I'll push this PR. Feel free to push/rebase on my branch to fix this issue.

[1] The current `master` requires a mass rebuild I'm not willing to do. I tested that commit on top of `nixos-unstable`. The issue might come from there.

From: "MForster" <MForster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby/nix-bundle-install: all packages with git sources are broken
Date: Tue, 24 Jan 2023 03:21:00 +0000
Message-ID: <212277.c1401345669@nixpkgs.nixlore.dev>
In-Reply-To: <212277@nixpkgs.nixlore.dev>
References: <212277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212277#issuecomment-1401345669
X-GitHub-Login: MForster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, my mastodon build broke as well with the same `webpush` error message. I've binary-searched the first failing commit to be https://github.com/NixOS/nixpkgs/commit/b591671a5051f2ae2667f17f225c7ec82e1a666b, which seemed innocuous to me at first glance. It does update a GitHub source, though.

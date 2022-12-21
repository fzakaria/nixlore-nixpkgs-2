From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect: add xdg-utils build dependency
Date: Wed, 21 Dec 2022 08:56:20 +0000
Message-ID: <205543.c1361029486@nixpkgs.nixlore.dev>
In-Reply-To: <205543@nixpkgs.nixlore.dev>
References: <205543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205543#issuecomment-1361029486
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/darwin-maintainers 
What is the current state of openconnect on darwin? A lot of dependencies seem to fail if we look at ofborg. However, on hydra they build successfully.

If I want to review this pr on my `aarch64-darwin` machine, it tries to rebuild 581 packages which may take very long. This makes the review process tedious. Is there a clever way to speed this up?

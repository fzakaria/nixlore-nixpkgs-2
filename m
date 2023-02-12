From: "ingenieroariel" <ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blink: init at 0.9.2
Date: Sun, 12 Feb 2023 18:41:24 +0000
Message-ID: <215404.c1427103208@nixpkgs.nixlore.dev>
In-Reply-To: <215404@nixpkgs.nixlore.dev>
References: <215404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215404#issuecomment-1427103208
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My apologies for cold tagging the reviewers, not sure what common etiquette is but please feel free to decline.

This PR adds the blink virtual machine and would allow many architectures to run x86_64 static packages. I have verified it works against pkgsStatic.pkgsCross.musl64.vim. Both in aarch64-linux and x64_64-linux.

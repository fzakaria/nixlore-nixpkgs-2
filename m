From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devilutionx: minor cleanup after review
Date: Wed, 10 Nov 2021 18:55:29 +0000
Message-ID: <144999.c965643605@nixpkgs.nixlore.dev>
In-Reply-To: <144999@nixpkgs.nixlore.dev>
References: <144999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144999#issuecomment-965643605
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the reason: I had installed devilutionx with `nix-env -i`, so that's why I could find its executable in this PR. I uninstalled it and I could no longer run it. Everything is correct, sorry for the confusion!

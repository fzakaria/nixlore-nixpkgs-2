From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dracut: init at 059
Date: Wed, 11 Jan 2023 02:39:01 +0000
Message-ID: <210075.c1378169515@nixpkgs.nixlore.dev>
In-Reply-To: <210075@nixpkgs.nixlore.dev>
References: <210075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210075#issuecomment-1378169515
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Generating initrd images is important for further customisation of the initrd though, so it would be nice to have.

It technically does work, and I generated a few initrds while testing the package. To get something practically useful for NixOS, though, would require writing way too much config (and while I am happy to support people trying to generate initrds with it, I really only care about `lsinitrd` and stuff)

From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: drop
Date: Mon, 11 Sep 2023 17:28:35 +0000
Message-ID: <254300.c1714301291@nixpkgs.nixlore.dev>
In-Reply-To: <254300@nixpkgs.nixlore.dev>
References: <254300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254300#issuecomment-1714301291
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was an oversight on my part. Sorry about that. The package on NPM doesn't contain a license, and not knowing much about how licenses work, I didn't know what to select for the license, so I picked `licenses.free`, and hoped that other folks would point out if that was wrong. Might be a good idea for the `nixpkgs` manual to explicitly say in the [`lib.licenses.unfree`](https://nixos.org/manual/nixpkgs/stable/#lib.licenses.unfree-unfree) that if a package does not have a license explicitly specified, the the package should be marked as `unfree`.

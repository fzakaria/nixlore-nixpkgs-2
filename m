From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: do not pass `__contentAddressed = false` as environment variable
Date: Tue, 02 May 2023 21:37:35 +0000
Message-ID: <229547.r1409925675@nixpkgs.nixlore.dev>
In-Reply-To: <229547@nixpkgs.nixlore.dev>
References: <229547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229547#pullrequestreview-1409925675
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This works for me. It properly filters it out on nix_2_3 and it still builds packages for me on nix 2.14.1.

Reviewed-by: ryantm <ryantm@users.noreply.github.com>

From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hello: 2.10 -> 2.12
Date: Sun, 06 Feb 2022 07:17:50 +0000
Message-ID: <156591.c1030767863@nixpkgs.nixlore.dev>
In-Reply-To: <156591@nixpkgs.nixlore.dev>
References: <156591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156591#issuecomment-1030767863
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `stdenvBootstrapTools.x86_64-darwin.test` which is now blocking nixpkgs-unstable.

I opened a PR to revert this for now: https://github.com/NixOS/nixpkgs/pull/158328

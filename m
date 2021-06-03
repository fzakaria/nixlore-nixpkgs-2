From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdesktop: 2.7.4 -> 2.7.5
Date: Thu, 03 Jun 2021 17:35:17 +0000
Message-ID: <125538.c854054000@nixpkgs.nixlore.dev>
In-Reply-To: <125538@nixpkgs.nixlore.dev>
References: <125538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125538#issuecomment-854054000
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jonringer is the sha256 correct in your patch? the previous version doesn't have sha256 prefix

nix can accept 4 different hash formats. previous one was a base-32 sha256, the new one is a base-64 sri hash.

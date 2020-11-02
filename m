From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] junit: remove (broken since 2015)
Date: Mon, 02 Nov 2020 09:56:16 +0000
Message-ID: <102423.c720365901@nixpkgs.nixlore.dev>
In-Reply-To: <102423@nixpkgs.nixlore.dev>
References: <102423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102423#issuecomment-720365901
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing a quick grep over nixpkgs, this seems fine once https://github.com/NixOS/nixpkgs/pull/98130 is merged.
`nix-shell -p nixpkgs-review --run "nixpkgs-review 102423"` will then tell.

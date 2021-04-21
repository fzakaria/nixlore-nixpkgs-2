From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sasquatch: 4.3 -> 4.4
Date: Wed, 21 Apr 2021 18:39:16 +0000
Message-ID: <119996.c824275349@nixpkgs.nixlore.dev>
In-Reply-To: <119996@nixpkgs.nixlore.dev>
References: <119996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119996#issuecomment-824275349
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lz4 ? null` is unnecessary because, if it's unused, it won't be included in the output / closure. Nix is lazy, so any unused variables (packages) won't be evaluated / built / etc.

From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: forward unpack hooks to cargo fetch
Date: Tue, 14 Mar 2023 00:55:13 +0000
Message-ID: <221093.c1467181999@nixpkgs.nixlore.dev>
In-Reply-To: <221093@nixpkgs.nixlore.dev>
References: <221093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221093#issuecomment-1467181999
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oops, didn't think about that

anyway, lgtm then. btw I don't think python3.pkgs.tokenizers is affected by this since it doesn't use `buildRustPackage`

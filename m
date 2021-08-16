From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] matrix-synapse: 1.39.0 -> 1.40.0
Date: Mon, 16 Aug 2021 09:24:45 +0000
Message-ID: <132559.c899362381@nixpkgs.nixlore.dev>
In-Reply-To: <132559@nixpkgs.nixlore.dev>
References: <132559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132559#issuecomment-899362381
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The (hacky) solution I came up with was to add this: `sed -i -e '1i#!/usr/bin/env python3' synapse/app/homeserver.py` to `postPatch`. Feel free to take it, if you don't have any better/cleaner solution.

From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.slimit: mark as disabled
Date: Wed, 12 May 2021 20:25:22 +0000
Message-ID: <122354.c840073698@nixpkgs.nixlore.dev>
In-Reply-To: <122354@nixpkgs.nixlore.dev>
References: <122354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122354#issuecomment-840073698
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do have `yuicompressor` in Nixpkgs (I missed it because I was looking for the `yui-compressor` binary), and `dcs` can use `yuicompressor` instead of `slimit`. This can be removed (if that's desired) after that's done. I'll file a PR shortly.

EDIT: Done in https://github.com/NixOS/nixpkgs/pull/122764.

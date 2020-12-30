From: "syberant" <syberant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitoxide: Fix build on darwin
Date: Wed, 30 Dec 2020 08:45:38 +0000
Message-ID: <107934.r559957049@nixpkgs.nixlore.dev>
In-Reply-To: <107934@nixpkgs.nixlore.dev>
References: <107934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107934#pullrequestreview-559957049
X-GitHub-Login: syberant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Like prusnak said, using lib instead of `stdenv.lib` is a bit cleaner.
Though it doesn't matter as much in such a small derivation.

Otherwise, thanks a lot for fixing it on Darwin!

Reviewed-by: syberant <syberant@users.noreply.github.com>

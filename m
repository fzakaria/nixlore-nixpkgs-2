From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: Fix overriding with overlay-style stdenv
Date: Tue, 11 Apr 2023 02:13:25 +0000
Message-ID: <225051.c1502592274@nixpkgs.nixlore.dev>
In-Reply-To: <225051@nixpkgs.nixlore.dev>
References: <225051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225051#issuecomment-1502592274
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this update also provide the following new stuff:

Much like the formatting changes, adding other unrelated changes complicates the review process. The overlay stdenv change commit should be a conversion of `buildGoModule` and nothing else. Other changes should be moved to separate commits.

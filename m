From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bazel_4: init at 4.0.0
Date: Sun, 31 Jan 2021 11:12:15 +0000
Message-ID: <106984.c770365152@nixpkgs.nixlore.dev>
In-Reply-To: <106984@nixpkgs.nixlore.dev>
References: <106984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106984#issuecomment-770365152
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re2 had some fixes to disable thread local https://github.com/google/re2/commit/f2a896b2705ae56af32f95aa214e03b18a6a3469 and https://github.com/google/re2/commit/d8d0c66b9c076b24aa9d622096b7debfb4a541fa
both should be included in the version used in bazel.

Not clear whether clang on darwin in nix should have thread local support or not though.
Also found this https://stackoverflow.com/questions/28094794/why-does-apple-clang-disallow-c11-thread-local-when-official-clang-supports/29929949#29929949

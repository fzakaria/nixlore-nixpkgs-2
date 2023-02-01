From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: 2.5.0 -> 2.6.0
Date: Wed, 01 Feb 2023 13:49:40 +0000
Message-ID: <213968.r1279153425@nixpkgs.nixlore.dev>
In-Reply-To: <213968@nixpkgs.nixlore.dev>
References: <213968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213968#pullrequestreview-1279153425
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The `doCheck = !stdenv.hostPlatform.isMusl` should be changed to `doCheck = true` since the bug issue with the tests under musl has been fixed in this release

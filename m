From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyd: add keyd service and test
Date: Sun, 19 Mar 2023 13:19:08 +0000
Message-ID: <221321.c1475254015@nixpkgs.nixlore.dev>
In-Reply-To: <221321@nixpkgs.nixlore.dev>
References: <221321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221321#issuecomment-1475254015
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I replaced `extraConfig` with next options: `settings` (ini format) and `ids` (list of string). Is [this solution](https://github.com/NixOS/nixpkgs/pull/221321/files#diff-24d39c72c95a447767bc244d33dd85eafef2954906458fcb66ae4b85092a10d0R6-R10) good? And corrected other recommendations, except hardening.

> can this service run without root, but with some capabilities or supplementary groups to grant it access to the necessary devices?

I didn't quite understand what was meant. `Keyd` is a system-wide service, so it cannot be run as `systemd --user...`.

P.S. Thanks for the detailed review.

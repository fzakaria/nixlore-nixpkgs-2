From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromedriver: add support for aarch64-darwin
Date: Tue, 04 Jan 2022 23:03:16 +0000
Message-ID: <152800.c1005235388@nixpkgs.nixlore.dev>
In-Reply-To: <152800@nixpkgs.nixlore.dev>
References: <152800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152800#issuecomment-1005235388
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was already a PR for this: https://github.com/NixOS/nixpkgs/pull/128979. @kalekseev did you try running chromedriver ("Tested basic functionality of all binary files (usually in ./result/bin/)" isn't checked). Apparently it might just segfault: https://github.com/NixOS/nixpkgs/pull/128979#issuecomment-1003599950.

(I just now noticed this change during a Chromium update since I wasn't pinged here.)

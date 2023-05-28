From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: fix `projectReferences = [ ... ]`
Date: Sun, 28 May 2023 12:13:53 +0000
Message-ID: <234235.c1566117254@nixpkgs.nixlore.dev>
In-Reply-To: <234235@nixpkgs.nixlore.dev>
References: <234235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234235#issuecomment-1566117254
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a manual sanity check, modifying the line `projectReferences = [ library ];` will fail the test correctly. My previous comment for change can be disregarded.

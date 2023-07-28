From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writers: use `callPackages` to import sub-groups of writers
Date: Fri, 28 Jul 2023 04:41:09 +0000
Message-ID: <245785.c1654994147@nixpkgs.nixlore.dev>
In-Reply-To: <245785@nixpkgs.nixlore.dev>
References: <245785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245785#issuecomment-1654994147
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured it out; it is caused by ofborg setting `allowAliases = false`, because `runCommandNoCC` is an alias. Not sure why this wasn't caught previously.

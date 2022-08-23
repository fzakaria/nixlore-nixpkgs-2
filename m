From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.sphinxHook: Add support for multiple builders
Date: Tue, 23 Aug 2022 14:15:24 +0000
Message-ID: <188032.c1224139375@nixpkgs.nixlore.dev>
In-Reply-To: <188032@nixpkgs.nixlore.dev>
References: <188032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188032#issuecomment-1224139375
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a quick shellcheck run, added `shell=bash` and ignored that `pname` might be unset.

From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issue with qtbase build on darwin-aarch64
Date: Sat, 13 Aug 2022 20:14:05 +0000
Message-ID: <185521.c1214216222@nixpkgs.nixlore.dev>
In-Reply-To: <185521@nixpkgs.nixlore.dev>
References: <185521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185521#issuecomment-1214216222
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tanshihaj My apologies for the breakage, I think I saw that we removed import of that file, so it would not matter if we've patched it. A partial revert is fine by me. Could you please prepare a PR with your tested changes?

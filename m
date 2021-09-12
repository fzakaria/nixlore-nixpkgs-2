From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.generators: fix toGitINI when passed a drv
Date: Sun, 12 Sep 2021 04:29:51 +0000
Message-ID: <137451.c917549864@nixpkgs.nixlore.dev>
In-Reply-To: <137451@nixpkgs.nixlore.dev>
References: <137451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137451#issuecomment-917549864
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is another change proposal: #137471

Instead of aborting if the value is a derivation, let it be handled by toINI. Then I changed toINI so it converts derivations to strings instead of aborting because it's an attrset.

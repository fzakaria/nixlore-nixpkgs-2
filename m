From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc10: fix MinGW build & use local copy of mcfgthread patches
Date: Mon, 04 Jan 2021 04:16:56 +0000
Message-ID: <107978.c753747448@nixpkgs.nixlore.dev>
In-Reply-To: <107978@nixpkgs.nixlore.dev>
References: <107978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107978#issuecomment-753747448
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@avnik Since https://github.com/NixOS/nixpkgs/pull/107783 was merged before this fix, `mingwSupport` for wine is now broken on master, but it should be okay to enable by default after this is merged. Then https://github.com/NixOS/nixpkgs/issues/103102 can be closed.

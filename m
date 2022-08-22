From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.paperwork-backend: Fix tests
Date: Mon, 22 Aug 2022 16:41:50 +0000
Message-ID: <187707.c1222618584@nixpkgs.nixlore.dev>
In-Reply-To: <187707@nixpkgs.nixlore.dev>
References: <187707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187707#issuecomment-1222618584
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's a flaky test, known upstream: https://gitlab.gnome.org/World/OpenPaperwork/paperwork/-/issues/1035

(yes I know it since a month, but I didn't think about disabling the test).

Can you change the PR to only disable this test?

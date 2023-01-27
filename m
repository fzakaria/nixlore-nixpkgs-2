From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtracefs: 1.5.0 -> 1.6.4, trace-cmd: 3.1.2 -> 3.1.6
Date: Fri, 27 Jan 2023 08:40:13 +0000
Message-ID: <207850.c1406182939@nixpkgs.nixlore.dev>
In-Reply-To: <207850@nixpkgs.nixlore.dev>
References: <207850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207850#issuecomment-1406182939
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested our main test case of record/report, seems to work fine including stack traces. I had to rebase on nixos-unstable to avoid other unrelated issues for the test (no manual changes in the rebase).

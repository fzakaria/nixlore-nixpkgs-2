From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09, staging] glibc: fix CVE-2020-6096
Date: Mon, 23 Nov 2020 21:17:01 +0000
Message-ID: <104685.c732431254@nixpkgs.nixlore.dev>
In-Reply-To: <104685@nixpkgs.nixlore.dev>
References: <104685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104685#issuecomment-732431254
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth this looks fine. I've build the small release set of NixOS against this PR and only the scipy build fails (which is IIRC unrelated to this change): https://hydra.h4ck.space/build/338254#tabs-constituents

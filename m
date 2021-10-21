From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2021-10-15
Date: Thu, 21 Oct 2021 08:45:03 +0000
Message-ID: <141684.c948392443@nixpkgs.nixlore.dev>
In-Reply-To: <141684@nixpkgs.nixlore.dev>
References: <141684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141684#issuecomment-948392443
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested master and the problem is not happening. This has to be because of something in this PR.
Checking what `file` outputs on the problematic binary, it just says `data`.
There has been no rust related commits on this PR, so it must be due to one of the dependencies behaving differently. Hopefully I can find the dependency rather than do a bisection.

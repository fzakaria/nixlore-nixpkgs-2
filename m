From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sage: 9.3rc4 -> 9.3
Date: Tue, 11 May 2021 19:33:21 +0000
Message-ID: <122592.c839054547@nixpkgs.nixlore.dev>
In-Reply-To: <122592@nixpkgs.nixlore.dev>
References: <122592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122592#issuecomment-839054547
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Related: The eclib update patch has stabilized too, even if it hasn't been merged yet. Should we pull that in as well? My main motivation for doing pari first is that I believe there are many standalone PARI/GP users so it's a bit unfair to them to ship NixOS 21.05 with an outdated version.

Which ticket is that?

In general I think it would be better to merge this PR first. The eclib update could still be done as a followup.

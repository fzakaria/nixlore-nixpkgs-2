From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tinydns: test more requests
Date: Sat, 15 May 2021 21:52:15 +0000
Message-ID: <123131.c841730573@nixpkgs.nixlore.dev>
In-Reply-To: <123131@nixpkgs.nixlore.dev>
References: <123131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123131#issuecomment-841730573
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice test, thanks!  I dropped the patch from #119066 into a commit on top of it, and it makes the test pass: cd93fa35da0.  I'd say let's just merge all of this now, and if other parts of djbdns end up needing similar treatment, we can handle them later.

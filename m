From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build the large Terminus font into the kernel
Date: Wed, 18 Jan 2023 08:44:23 +0000
Message-ID: <210205.c1386685529@nixpkgs.nixlore.dev>
In-Reply-To: <210205@nixpkgs.nixlore.dev>
References: <210205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210205#issuecomment-1386685529
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know when it's appropriate to bump a PR like this, but as far as I'm concerned, this is complete.
This improves the situation for the hidpi usecase, but my unhealthy obsession with correctness isn't fully satisfied, because it doesn't actually solve the underlying problem with fonts that are loaded by userspace. See also #202846.

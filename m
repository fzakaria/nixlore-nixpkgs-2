From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Backport Darwin TBD Fixes to 20.09
Date: Tue, 27 Apr 2021 18:30:33 +0000
Message-ID: <118103.c827824648@nixpkgs.nixlore.dev>
In-Reply-To: <118103@nixpkgs.nixlore.dev>
References: <118103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118103#issuecomment-827824648
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that the key pull request that needs to be backported is this one:

https://github.com/NixOS/nixpkgs/pull/98541

However, that pull request cannot be easily backported to 20.09 because it depends on a few other changes that were made post-20.09

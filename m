From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drat-trim: 2020-06-05 -> 2023-05-22
Date: Tue, 12 Sep 2023 16:27:21 +0000
Message-ID: <254490.c1716048035@nixpkgs.nixlore.dev>
In-Reply-To: <254490@nixpkgs.nixlore.dev>
References: <254490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254490#issuecomment-1716048035
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I see that upstream has tagged a release but named it 05.22.2023, which is not lexicographically sortable in comparison to other versions of the same format (e.g. if say 03.15.2024 is released next year, it will be read as older than 05.22.2023).

Do we want to systematically rewrite such upstream version numbers into the yyyy-mm-dd format that we were already using for untagged releases, from now on? (Assuming that upstream continues to use their new format.)

From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] insync: 3.3.5.40925 -> 3.8.5.50499
Date: Tue, 31 Jan 2023 22:14:50 +0000
Message-ID: <205954.c1411141575@nixpkgs.nixlore.dev>
In-Reply-To: <205954@nixpkgs.nixlore.dev>
References: <205954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205954#issuecomment-1411141575
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Silly me, I synced with master branch today, and I didn't realize python37 was removed. fwiw, you can apply this patch to 22.11 branch if you need it urgently.

Unfortunately insync has silly packaging, currently this one relies on python 3.7. The other package from insync against the latest ubuntu though relies on glibc 2.36, so it can't be used neither... I will watch the situation and see what I can do to fix it..

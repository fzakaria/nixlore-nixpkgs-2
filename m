From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_4: drop (EOL)
Date: Mon, 02 Oct 2023 17:29:51 +0000
Message-ID: <258569.c1743451766@nixpkgs.nixlore.dev>
In-Reply-To: <258569@nixpkgs.nixlore.dev>
References: <258569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258569#issuecomment-1743451766
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've fixed linux_testing_bcachefs by just inlining the linux_6_4 definition in its definition.  That way we don't keep the kernel around otherwise, but also don't break bcachefs while it's being updated.

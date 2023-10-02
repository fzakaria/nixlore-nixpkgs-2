From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_4: drop (EOL)
Date: Mon, 02 Oct 2023 16:45:48 +0000
Message-ID: <258569.c1743367842@nixpkgs.nixlore.dev>
In-Reply-To: <258569@nixpkgs.nixlore.dev>
References: <258569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258569#issuecomment-1743367842
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, not sure what to do about bcachefs. Anybody know if #256638 is ready to go?

If we would drop it now, people would have to stick on the current nixpkgs revision as it would leave no way to upgrade the system when running on bcachefs. This seems worse than having the EOL kernel for a while longer and still being able to upgrade all other userspace software. But it also seems that we get it soon in staging, so the issue solves itself after the next staging cycle.

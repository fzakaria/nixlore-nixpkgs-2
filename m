From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbsd: Adapt to BSD-common infra changes for FreeBSD
Date: Thu, 06 Oct 2022 16:55:39 +0000
Message-ID: <194698.c1270408012@nixpkgs.nixlore.dev>
In-Reply-To: <194698@nixpkgs.nixlore.dev>
References: <194698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194698#issuecomment-1270408012
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `BSD_PATH` was the name it was already using, but I am happy to change it.

Yeah, I saw that you didn't introduce it.  I think it would be worth changing though, as I assumed it would refer to the root directory, which made seeing how the change worked quite confusing.

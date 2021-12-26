From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_zen: 5.15.8-zen1 -> 5.15.11-zen1
Date: Sun, 26 Dec 2021 06:35:02 +0000
Message-ID: <151733.c1001113334@nixpkgs.nixlore.dev>
In-Reply-To: <151733@nixpkgs.nixlore.dev>
References: <151733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151733#issuecomment-1001113334
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's the kernel, testing backports is hardly necessary IMO. If it works on unstable, there is not much reason to thoroughly test it on stable too. If the smoke tests pass, that's good enough for me personally.

The only time I'd be cautious is major version bumps where stable's userspace might not fully support the new major kernel revision yet but even there breakage would be an extraordinary occurrence given the kernel devs' stance on userspace compatibility.

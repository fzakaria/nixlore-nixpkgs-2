From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd decryption prompt times out after 90 seconds
Date: Fri, 15 Aug 2025 00:25:20 +0000
Message-ID: <250003.c3190273397@nixpkgs.nixlore.dev>
In-Reply-To: <250003@nixpkgs.nixlore.dev>
References: <250003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250003#issuecomment-3190273397
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hustlerone I don't think this should have been closed (yet). Although there are various workarounds for the timeout, they aren't documented, and the determination was not made here that those workarounds constitute a sufficient solution.

Offline, I've concluded with other maintainers that these workarounds will *have* to be sufficient, because there is no general solution. But that was not made clear here, and more importantly it still needs to be put into documentation, which I am working on as a part of a systemd stage 1 migration guide.

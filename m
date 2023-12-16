From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: disable NSCD when DNSSEC validation is disabled in timesyncd
Date: Sat, 16 Dec 2023 15:35:02 +0000
Message-ID: <239201.r1785184939@nixpkgs.nixlore.dev>
In-Reply-To: <239201@nixpkgs.nixlore.dev>
References: <239201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239201#pullrequestreview-1785184939
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking good!

I got the test to succeed with the patch applied, and verified it times out without the patch applied.

I think the VM test could be made a bit easier to understand and some comments could be added.
We also can move the LD_LIBRARY path env to a NixOS config to only apply when it's needed.

I put some comments inline.

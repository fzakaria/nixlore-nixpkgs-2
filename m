From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] systemd-boot-builder.py: fix crash, clean up code
Date: Tue, 22 Feb 2022 02:17:34 +0000
Message-ID: <156798.c1047361934@nixpkgs.nixlore.dev>
In-Reply-To: <156798@nixpkgs.nixlore.dev>
References: <156798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156798#issuecomment-1047361934
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks everyone for taking the time to review this PR :two_hearts:

@edrex for some reasons I won't explain here, I've been working on a NixOS live USB for a few days already, and trying to clone the nixpkgs repo (unsurprisingly) freezes the entire system, so I haven't been able to revert ce8c102a468a795fca428d2e9576652ad8d13e59 yet.

In the meantime, @sternenseemann rebased this PR on master, making it mergeable as-is by resolving the conflict in the first commit instead of prepending a proper revert commit. Thus, do you think backporting 7c21a5f6e54ece0fd74534ebf6663261bfaaf3a1 (or even this entire PR) would be reasonable?

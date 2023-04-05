From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gptfdisk: Backport upstream fix for popt 1.19
Date: Wed, 05 Apr 2023 11:07:19 +0000
Message-ID: <221066.c1497308105@nixpkgs.nixlore.dev>
In-Reply-To: <221066@nixpkgs.nixlore.dev>
References: <221066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221066#issuecomment-1497308105
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is so stupid. We cannot just fork and edit the code on GitHub because it is on SourceForge right (license things)? I find it a bit strange that distros have resorted to creating patches and workarounds rather than fixing the issue at its source. Is there a reason why the actual owner of this package doesn't fix it?

It has been fixed for a while now, there just hasn't been a release with the fix in it. All of the distro patches (except maybe the fedora one) are based on the upstream commits (Arch is split because it was technically two commits upstream and Debian+Gentoo just combined them into one patch file)

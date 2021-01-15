From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 89: libvirt-6.3.0: 2 advisories [8.1]
Date: Fri, 15 Jan 2021 19:30:27 +0000
Message-ID: <93268.c761147395@nixpkgs.nixlore.dev>
In-Reply-To: <93268@nixpkgs.nixlore.dev>
References: <93268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93268#issuecomment-761147395
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm reading this correctly, CVE-2019-3886 was fixed in this commit: https://github.com/libvirt/libvirt/commit/2a07c990bd9143d7a0fe8d1b6b7c763c52185240

That commit is present in libvirt >= v5.3.0, so we should be safe for that one.

Similarly, it looks like  CVE-2017-1000256  was fixed in https://github.com/libvirt/libvirt/commit/441d3eb6d1be940a67ce45a286602a967601b157

That's libvirt >= v3.9.0.

---------

I think nixpkgs's libvirt is new enough to not be vulnerable to either of those CVEs, and the CVE is just missing version information.
This should be safe to close.

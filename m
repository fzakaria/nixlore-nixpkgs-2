From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 110: libbpf-0.6.1: 2 advisories [6.5]
Date: Mon, 17 Jan 2022 12:44:43 +0000
Message-ID: <155331.c1014480950@nixpkgs.nixlore.dev>
In-Reply-To: <155331@nixpkgs.nixlore.dev>
References: <155331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155331#issuecomment-1014480950
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this! I don't see how this crosses privilege boundaries (so probably not worth a CVE for me), but we've discussed upgrading libbpf despite the lack of release since these versions yet for bcc 0.24.
I'll proceed with it tomorrow evening (~now+25h) unless waiting just a bit more would get us a release to properly upgrade to.

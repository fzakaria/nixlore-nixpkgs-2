From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [22.11] signal-desktop: backport various things
Date: Mon, 23 Jan 2023 09:25:33 +0000
Message-ID: <209351.c1400028626@nixpkgs.nixlore.dev>
In-Reply-To: <209351@nixpkgs.nixlore.dev>
References: <209351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209351#issuecomment-1400028626
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine for me for some time on unstable now, I guess we should prioritize the merge now as there occurred multiple CVEs before v6.2:
https://nvd.nist.gov/vuln/detail/CVE-2023-24069
https://nvd.nist.gov/vuln/detail/CVE-2023-24068

(Blog post about it: https://johnjhacking.com/blog/cve-2023-24068-cve-2023-24069/)

From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] envoy: 1.25.1 -> 1.25.3
Date: Sun, 23 Apr 2023 17:15:15 +0000
Message-ID: <223069.c1519113731@nixpkgs.nixlore.dev>
In-Reply-To: <223069@nixpkgs.nixlore.dev>
References: <223069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223069#issuecomment-1519113731
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're going to have to bump this past 1.25.3 or mark it with `knownVulnerabilities` because of:

https://nvd.nist.gov/vuln/detail/CVE-2023-27488
https://nvd.nist.gov/vuln/detail/CVE-2023-27492
https://nvd.nist.gov/vuln/detail/CVE-2023-27491
https://nvd.nist.gov/vuln/detail/CVE-2023-27496
https://nvd.nist.gov/vuln/detail/CVE-2023-27493

I've tried bumping to 1.25.5 but I get an inconsistent deps hash.

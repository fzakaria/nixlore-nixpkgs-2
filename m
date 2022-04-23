From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 112: mruby-3.0.0: 9 advisories [9.8]
Date: Sat, 23 Apr 2022 15:21:06 +0000
Message-ID: <166674.c1107519958@nixpkgs.nixlore.dev>
In-Reply-To: <166674@nixpkgs.nixlore.dev>
References: <166674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166674#issuecomment-1107519958
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - CVE-2022-0630: 3.0.0 not vulnerable. Effectively a duplicate of CVE-2022-0623. Tested personally.
 - CVE-2022-0614: 3.0.0 not vulnerable. Slightly different manifestation of CVE-2022-0623/CVE-2022-0630, but still the same fix. Tested personally.
 - CVE-2022-0632: 3.0.0 doesn't appear vulnerable. Bug is in (unreleased) 3.1.0's codegen of `super`, which is significantly simpler in 3.0.0. Tested personally.

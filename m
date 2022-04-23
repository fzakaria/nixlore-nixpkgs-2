From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 113: mruby-3.0.0: 3 advisories [9.8]
Date: Sat, 23 Apr 2022 16:06:17 +0000
Message-ID: <168676.c1107527038@nixpkgs.nixlore.dev>
In-Reply-To: <168676@nixpkgs.nixlore.dev>
References: <168676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168676#issuecomment-1107527038
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - CVE-2022-1212: fixed in #168720
 - CVE-2022-1106: the fix for this basically reverts a couple of lines to the state they were in in 3.0.0. Checked poc doesn't trigger asan.
 - CVE-2022-1201: The troublesome dereference in doesn't exist in 3.0.0. Checked poc doesn't produce a segfault.

From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 112: mruby-3.0.0: 9 advisories [9.8]
Date: Sat, 23 Apr 2022 14:24:53 +0000
Message-ID: <166674.c1107510001@nixpkgs.nixlore.dev>
In-Reply-To: <166674@nixpkgs.nixlore.dev>
References: <166674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166674#issuecomment-1107510001
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - CVE-2022-0570: 3.0.0 not vulnerable. This is an error in the new send implementation of (unreleased) 3.1.0 (see https://github.com/mruby/mruby/blob/5d9239c2c4644fa8a59d9f5159b4950569dd5e0e/doc/mruby3.1.md#op_send-and-op_sendb). Tested personally.
 - CVE-2022-0631: 3.0.0 not vulnerable. Again, this is an error in the changed argument handling in (unreleased) 3.1.0. In the codegen part this time. Tested personally.
 - CVE-2022-0623: 3.0.0 not vulnerable. The fix changes an assertion back into what it was in 3.0.0. Tested personally.
 - CVE-2022-0717: 3.0.0 not vulnerable. Again, a bug in 3.1.0's new argument handling code. Tested personally.
 - CVE-2022-1071: Supplied example doesn't appear to trigger issue in 3.0.0, but it's probably worth applying the parts of the patch that apply to 3.0.0 as they are simply equivalent constructs that are more cautious of the possibility of the location of the lvalue being altered by the action of the function call.

From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xml-security-c: 2.0.2 -> 2.0.4
Date: Sat, 25 Dec 2021 05:51:55 +0000
Message-ID: <148831.c1000978658@nixpkgs.nixlore.dev>
In-Reply-To: <148831@nixpkgs.nixlore.dev>
References: <148831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148831#issuecomment-1000978658
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 2.0.4 fixes a regression in 2.0.3 allowing the code to build on pre-1.1 OpenSSL versions.

Version 2.0.3 adds support for OpenSSL 3.0.0, though using a number of now-deprecated function calls.

Tested running `xsec-xtest` all tests passed, build result looks good to me

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 91: openssh-8.2p1: 1 advisory [7.8]
Date: Fri, 07 Aug 2020 14:38:12 +0000
Message-ID: <94720.c670549445@nixpkgs.nixlore.dev>
In-Reply-To: <94720@nixpkgs.nixlore.dev>
References: <94720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94720#issuecomment-670549445
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is not going to be a fix for this.

> The scp command is a historical protocol (called rcp) which relies upon that style of argument passing and encounters expansion problems. It has proven very difficult to add "security" to the scp model. All attempts to "detect" and "prevent" anomalous argument transfers stand a great chance of breaking existing workflows. Yes, we recognize it the situation sucks. But we don't want to break the easy patterns people use scp for, until there is a commonplace replacement. People should use rsync or something else instead if they are concerned.

via https://github.com/cpandya2909/CVE-2020-15778/#openssh-reply

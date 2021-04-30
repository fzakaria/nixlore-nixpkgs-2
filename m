From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GlobalProtect-OpenConnect: init at 1.2.6
Date: Fri, 30 Apr 2021 02:38:28 +0000
Message-ID: <106465.c829755963@nixpkgs.nixlore.dev>
In-Reply-To: <106465@nixpkgs.nixlore.dev>
References: <106465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106465#issuecomment-829755963
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I applied those suggestions to make `openresolv` referenced only on Linux, not Darwin.  I confirmed it builds on my home machine; I'll need to test that it still functions on my work machine tomorrow.  @tricktron, are you able to test on Darwin?  At least that it builds, if not that it can actually connect to a VPN?

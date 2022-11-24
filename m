From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: golangci-lint shells out to go
Date: Thu, 24 Nov 2022 10:54:58 +0000
Message-ID: <202592.c1326283785@nixpkgs.nixlore.dev>
In-Reply-To: <202592@nixpkgs.nixlore.dev>
References: <202592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202592#issuecomment-1326283785
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't handle every scenario.

> also, I have successfully merged changes like this to other tools that shell out, so this seemed non-controversial: https://github.com/NixOS/nixpkgs/pull/198048

Afraid it is now. I'm the `kubernetes` maintainer and I've removed `kubectl` and other deps from other packages several times because it's confusing, problematic (version skew), difficult to override and sometimes just unwanted bloat.

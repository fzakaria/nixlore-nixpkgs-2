From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-collector: 0.76.1 -> 0.77.0
Date: Wed, 10 May 2023 08:34:34 +0000
Message-ID: <230836.c1541579890@nixpkgs.nixlore.dev>
In-Reply-To: <230836@nixpkgs.nixlore.dev>
References: <230836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230836#issuecomment-1541579890
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I did some digging into the dependency that throws the issue:

https://github.com/shoenig/go-m1cpu/
It requires CGO which we have on by default so no issue there

And I found this:
https://github.com/shoenig/go-m1cpu/pull/8

I'll quickly try make an update patch
